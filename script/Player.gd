extends KinematicBody2D
#----------------------
var velocity = Vector2.ZERO
#----------------------
export var move = true
#----------------------
var heart_stars : int = 3
var speed_x = 0#10
var gravity_y = 12
var jump_force = 0
var shooter = 0
var change
var snap_select = Vector2.DOWN * 8
var ground
var power = 3
var recuperation = 10
var dead = false
var slope_detect
var limit_speed = 26#28
var limit_velocityx : float = 100.0#100
var partc : float = 0
var jump_value_y = -220
var jump_impact = 0
#---------------------
const bullet = preload("res://scene/Player/Bullet.tscn")
const particules = preload("res://scene/Player/ACCparticules.tscn")
const efectbm = preload("res://scene/Player/BoomberangEFECT.tscn")
const dpart = preload("res://scene/Player/(TEST)PlayerParticules.tscn")
#----------------------
onready var anim : AnimatedSprite = $AnimatedSprite


var key_right = Input.get_action_strength("right")
var key_left = Input.get_action_strength("left")
var key_jump = Input.is_action_just_pressed("jump")
var key_after_puff = Input.is_action_just_released("puff")
var key_puff = Input.is_action_pressed("puff")
var key_run = Input.get_action_strength("run")

func _ready():
	randomize()
	$AnimatedSprite.visible = true
	$Camera2D.zoom.x = 0.5
	$Camera2D.zoom.y = $Camera2D.zoom.x
	$Camera2D.smoothing_enabled = false
	$Camera2D.limit_smoothed = false
	$Camera2D.smoothing_enabled = false
	
	self.scale.x = 1
	self.scale.y = self.scale.x

func _physics_process(_delta):
	
	key_right = Input.get_action_strength("right")
	key_left = Input.get_action_strength("left")
	key_jump = Input.is_action_just_pressed("jump")
	key_after_puff = Input.is_action_just_released("puff")
	key_puff = Input.is_action_pressed("puff")
	key_run = Input.get_action_strength("run")
	
	#------------FUNCTIONS----------
	if move: animation()
	damaged()
	
	if dead:
		$CollisionShape2DP.disabled = true
	else:
		$CollisionShape2DP.disabled = false
	
	moviment()
	#-------------RECUPERATION------
	if not dead:
		recuperation += 0.1 * Global.deltal
	recuperation = clamp(recuperation, 0, 10)
	
	if key_after_puff and power >= 3 and not dead:
		if move:
			shoot()
			shooter = 3
			power = 0
			speed_x = 5
			$AttackSFX.playing = true
	
	shooter -= 0.2 * Global.deltal
	if not dead and key_puff:
		power += 0.05 * Global.deltal
	else:
		power = 0
	
	shooter = max(shooter, 0)
	power = clamp(power, 0, 3)
	
	Global.player_power = power
	#--------JUMP FORCE-----------------
	if jump_force < 0: jump_force = 0
	#--------MOVE AND SLIDE-----------------
	velocity.y = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45)).y
	#-----------SLOPE WALL----------------
	if is_on_floor():
		snap_select = Vector2.DOWN * 8
	if is_on_wall():
		velocity.x = 0
	#---------ROUND POS----------------
	$Camera2D.position.x = round($Camera2D.position.x)
	$Camera2D.position.y = round($Camera2D.position.y)
	#---------CAMERA 2D----------------

func moviment():
	if Global.door_cutscene: back()
	
	elif not Global.door_cutscene or not move or dead:
		#----right
		if key_right:
			velocity.x += round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == 1:
				$Position2D.position.x *= -1
		#----left
		if key_left:
			velocity.x -= round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == -1:
				$Position2D.position.x *= -1
		
		if key_right or key_left:
			speed_x += 0.2 * Global.deltal
		else:
			speed_x = 0
	
	if speed_x > limit_speed: speed_x = limit_speed
	if speed_x < 8: speed_x = 8
	
	if round(velocity.x) > 0: 
		anim.flip_h = false
	elif round(velocity.x) < 0: 
		anim.flip_h = true
	
	if anim.flip_h:
		$Position2D.position.x = -9
	else:
		$Position2D.position.x = 9
	
	if is_on_floor(): velocity.x *= 0.92#90
	
	if dead:
		$Camera2D.current = false 
		velocity.x = 0
	else:
		$Camera2D.current = true
	
	limit_velocityx = clamp(limit_velocityx, 32.0, 109.0)
	
	velocity.x = clamp(velocity.x, -limit_velocityx, limit_velocityx)
	
	if abs(round(velocity.x)) < speed_x * 0.2: velocity.x = 0
	
	#--------FLOOR----------
	if not is_on_floor():
		jump_force = 3
		
		if round(velocity.y) < 0:
			if Input.get_action_strength("jump"):
				velocity.y += gravity_y * Global.deltal
			else:
				velocity.y += gravity_y * 2 * Global.deltal
		else:
			velocity.y += gravity_y * Global.deltal
	
	if is_on_floor():
		if get_floor_normal().x == 0:
			velocity.y = 0
		else:
			if abs(velocity.x) == 0:
				velocity.y = 0
		
		if not Global.door_cutscene and key_jump:# and not dead:
			if move:
				snap_select = Vector2.ZERO
				
				velocity.y = jump_value_y
				$JumpSFX.playing = true
		
		jump_force -= 0.7 * Global.deltal
	
	if is_on_wall():
		speed_x = 8
	if velocity.y > 450: velocity.y = 450

func animation():
	anim.global_rotation = get_floor_normal().x
	
	var acce : bool
	
	jump_impact -= 0.3
	jump_impact = clamp(jump_impact, 0, 3)
	
	partc -= 0.1
	partc = clamp(partc, 0, 1)
	if Input.is_action_just_pressed("jump") and is_on_floor():
		jump_impact = 3
	if (Input.get_action_strength("right") and round(velocity.x) < 0) or (Input.get_action_strength("left") and round(velocity.x) > 0):
		acce = true
		
		if is_on_floor() and partc == 0:
			newparticules()
			partc = 1
		speed_x = 7.0#8.0
	else:
		acce = false
	
	if not dead:
		if is_on_floor():
			if jump_force == 0:
				if shooter == 0:
					if abs(round(velocity.x)) > 0:
						if not acce:
								anim.play("walk")
								anim.speed_scale = abs(round(velocity.x)) * 0.065#0.040
						else:
							anim.play("acceleration")
							anim.frame = 1#0
							anim.stop()
					else:
							anim.play("idle")
							anim.speed_scale = 3
				else:
					anim.play("attack")
					anim.frame = round(shooter)
					anim.stop()
			else:
				anim.play("jump")
				if jump_force > 1.5:
					anim.frame = 3
				else:
					anim.frame = 1
				anim.stop()
		else:
			anim.play("jump")
			if jump_impact > 2 and jump_impact < 3:
				anim.frame = 4
			elif jump_impact > 1 and jump_impact < 2:
				anim.frame = 0
			else:
				anim.frame = 2
			anim.stop()
	else:
		anim.play("died")
		anim.speed_scale = 3
	
	if not dead:
		if Global.player_power > 0:
			if Global.player_power > 2.9:
				$AnimationPlayer2.play("an")
			else:
				$AnimationPlayer2.play("a")
		else:
			$AnimationPlayer2.play("...")
	else:
		$AnimationPlayer2.play("...")
	
	if anim.flip_h:
		$Sprite.global_rotation -= 0.7
		$Sprite.position.x = 0
	else:
		$Sprite.global_rotation += 0.7
		$Sprite.position.x = 0
	

func shoot():
	#-----------VARIABLES--------------
	var bullet_instance = bullet.instance()
	get_parent().add_child(bullet_instance)
	bullet_instance.position = $Position2D.global_position
	#-----------SYSTEM-----------------
	if anim.flip_h == false:
		bullet_instance.set_direction(1)
	else:
		bullet_instance.set_direction(-1)

func newparticules():
	#-----------VARIABLES--------------
	var particule_instance = particules.instance()
	get_parent().add_child(particule_instance)
	particule_instance.position = self.global_position

func boomberangEFFECT():
	#-----------VARIABLES--------------
	var efectbm_instance = efectbm.instance()
	get_parent().add_child(efectbm_instance)
	efectbm_instance.position = $Sprite/Position2D.global_position

func front():
	anim.play("front_back")
	anim.frame = 1
	anim.stop()

func back():
	anim.play("front_back")
	anim.frame = 0
	anim.stop()


func _on_Area2D_area_entered(area):
	if (recuperation > 9.9 and area.is_in_group("Danger") and not Global.door_cutscene) or (area.is_in_group("Mortal") and not Global.door_cutscene):
		if area.is_in_group("Danger") and not dead:
			damage(-1)
		
		elif area.is_in_group("Mortal") and not dead:
			damage(-3)
		
		if Global.player_life <= 0 and not dead:
			died()
	
	if area.is_in_group("Jump"):
		if Input.is_action_pressed("jump"):
			velocity.y = -280
		else:
			velocity.y = -210

func _on_Area2D_body_entered(body):
	if (recuperation > 9.9 and body.is_in_group("Danger") and not Global.door_cutscene) or (body.is_in_group("Mortal") and not Global.door_cutscene):
		if body.is_in_group("Danger") and not dead:
			damage(-1)
		elif body.is_in_group("Mortal") and not dead:
			damage(-3)
			
		if Global.player_life <= 0 and not dead:
			died()

func damage(damage):
	velocity.x -= $Position2D.position.x * 52
	
	Global.player_life += damage
	recuperation = 0
	if Global.player_life > 0: $DamageSFX.playing = true

func damaged():
	if recuperation < 9.9:
		$AnimationPlayer.play("damage")

func died():
	var dpart_instance = dpart.instance()
	
	dpart_instance.position = self.position
	dpart_instance.linear_velocity.x = velocity.x * 0.5
	dpart_instance.anim = "default"
	
	get_parent().call_deferred("add_child", dpart_instance)
	
	dead = true
	$DiedSFX.playing = true
	queue_free()

func juiceCamera():
	var time = 2
	for _r in range(24):
		$Camera2D.offset.x = rand_range(-time, time)
		$Camera2D.offset.y = rand_range(-time, time)
		
		time -= 0.1
		time = clamp(time, 0, 2)
		yield(get_tree().create_timer(0.005), "timeout")
	
	$Camera2D.offset.x = 0
	$Camera2D.offset.y = 0
	

func zoomCamera():
	var time = 1
	for _r in range(24):
		$Camera2D.offset.x = rand_range(-time, time)
		$Camera2D.offset.y = rand_range(-time, time)
		
		time -= 0.1
		time = clamp(time, 0, 1)
		yield(get_tree().create_timer(0.005), "timeout")
	
	$Camera2D.offset.x = 0
	$Camera2D.offset.y = 0
