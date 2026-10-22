extends KinematicBody2D
#----------------------
var velocity = Vector2.ZERO
#----------------------
#export var right_limit_x = 1297
#export var left_limit_x = 0
#export var bottom_limit_y = 7
#export var top_limit_y = -46
export var move = true
#----------------------
var heart_stars : int = 3
var speed_x = 0#10
var gravity_y = 12 * 60#11 * 60
var jump_force = 0
var shooter = 0
var change
var snap_select = Vector2.DOWN * 16
var ground
var power = 3
var recuperation = 10
var dead = false
var slope_detect
var limit_speed = 28#28
var limit_velocityx : int = 100
#---------------------
const bullet = preload("res://scene/Bullet.tscn")
#----------------------
export var jump = false
onready var anim : AnimatedSprite = $AnimatedSprite

func _ready():
	$AnimatedSprite.visible = true

func _physics_process(delta):
	#------------FUNCTIONS----------
	if move: animation()
	damaged()
	
	if dead:
		if not jump: $CollisionShape2DP.disabled = true
	else:
		$CollisionShape2DP.disabled = false
	
	if jump: velocity.y = -110
	#Global.player_life = heart_stars
	#-------------RECUPERATION------
	recuperation += 0.1
	recuperation = clamp(recuperation, 0, 10)
	#-----------KEYS INPUT--------
	var key_right = Input.get_action_strength("right")
	var key_left = Input.get_action_strength("left")
	var key_jump = Input.is_action_just_pressed("jump")
	var key_after_puff = Input.is_action_just_released("puff")
	#var key_run = Input.get_action_strength("run")
	#----------MOVEMENT PLAYER---------------------
	
	if Global.door_cutscene or not move or dead:
		if Global.door_cutscene: velocity.y = 440
		#if not move:$AnimatedSprite.play("idle")
		if not dead: velocity.x = 0
		if Global.door_cutscene:back()
		
	elif not Global.door_cutscene or move or not dead:
		if key_right:
			velocity.x += round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == 1:
				$Position2D.position.x *= -1
		if key_left:
			velocity.x -= round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == -1:
				$Position2D.position.x *= -1
		
		if key_right or key_left:
			speed_x += 0.2 #* delta
		else:
			speed_x -= 0.5#speed_x -= 0.5 #* delta
	
	if speed_x > limit_speed: speed_x = limit_speed
	if speed_x < 8: speed_x = 8
	
	if round(velocity.x) > 0: 
		anim.flip_h = false
		$Position2D.position.x = 9
	elif round(velocity.x) < 0: 
		anim.flip_h = true
		$Position2D.position.x = -9
	
	if is_on_floor(): velocity.x *= 0.90
	
	if dead:
		$Camera2D.current = false 
		velocity.x = 0
	else:
		$Camera2D.current = true
	
	limit_velocityx = clamp(limit_velocityx, 32, 109)
	
	velocity.x = clamp(velocity.x, -limit_velocityx, limit_velocityx)
	
	if abs(round(velocity.x)) < speed_x * 0.2: velocity.x = 0
	#print(velocity.x)
	#--------FLOOR----------
	if is_on_floor():
		if get_floor_normal().x == 0: velocity.y = 0
		if not Global.door_cutscene and key_jump and not dead:
			if move and not Global.bonusstage:
				velocity.y = -220
				snap_select = Vector2.ZERO
				$JumpSFX.playing = true
		
		jump_force -= 0.7 * Global.deltal
	else:
		jump_force = 3
		velocity.y += gravity_y  * delta
	
	if velocity.y > 250: velocity.y = 250
	#--------SHOOT KEY------------------
	if key_after_puff and power >= 0.4 and not dead:
		if move:
			shoot()
			shooter = 3
			power -= 1.5
			$AttackSFX.playing = true
	shooter -= 0.2
	power += 0.02 
	
	shooter = max(shooter, 0)
	power = clamp(power, 0, 3)
	
	Global.player_power = power
	#--------JUMP FORCE-----------------
	if jump_force < 0: jump_force = 0
	#--------MOVE AND SLIDE-----------------
	velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))
	#-----------SLOPE WALL----------------
	if is_on_floor():
		snap_select = Vector2.DOWN * 8#16
	#else:
	#	snap_select = Vector2.ZERO
		
	#---------EXPORT--------------------
	
	#---------ROUND POS----------------
	anim.position.x = round(anim.position.x)
	anim.position.y = round(anim.position.y)
	#---------CAMERA 2D----------------
	#$Camera2D.limit_right = right_limit_x
	#$Camera2D.limit_left = left_limit_x
	#$Camera2D.limit_bottom = bottom_limit_y
	#$Camera2D.limit_up = top_limit_y
#---------END-----------------
func animation():
	anim.global_rotation = get_floor_normal().x
	
	
	var acce : bool
	if Input.get_action_strength("right") and round(velocity.x) < 0 or Input.get_action_strength("left") and round(velocity.x) > 0:
		acce = true
		speed_x = 5.0
	else:
		acce = false
	
	if not dead:
		if is_on_floor():
			if jump_force == 0:
				if shooter == 0:
					if abs(round(velocity.x)) > 0:
						if not acce:
							if abs(round(speed_x)) < 11:
								anim.play("walk")
								anim.speed_scale = abs(round(velocity.x)) * 0.035#0.030
							else:
								anim.play("run")
								anim.speed_scale = abs(round(velocity.x)) * 0.045#0.035
							#$AnimatedSprite.speed_scale = abs(round(velocity.x)) * 0.045#0.03
						else:
							anim.play("front_back")#("died")
							anim.frame = 1#0
							anim.stop()
					else:
						if slope_detect:
							#$AnimatedSprite.play("idle_angulos")
							#if ground == -1: $AnimatedSprite.frame = 0
							#elif ground == 1: $AnimatedSprite.frame = 1
							#elif ground == -2: $AnimatedSprite.frame = 2
							#elif ground == 2: $AnimatedSprite.frame = 3
							anim.stop()
						else:
							anim.play("idle")
							anim.speed_scale = 2
				else:
					anim.play("attack")
					anim.frame = round(shooter)
					anim.stop()
			else:
				anim.play("jump")
				anim.frame = 1#3
				anim.stop()
		else:
			anim.play("jump")
			if velocity.y < -50:
				anim.frame = 0#0
			#elif velocity.y < 0:
			#	$AnimatedSprite.frame = 2#1
			else:
				anim.frame = 2#2
			anim.stop()
	else:
		anim.play("died")
		anim.speed_scale = 3
#------------------------------------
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

func front():
	anim.play("front_back")
	anim.frame = 1
	anim.stop()
func back():
	anim.play("front_back")
	anim.frame = 0
	anim.stop()


func _on_Area2D_area_entered(area):
	if recuperation > 9.9 and area.is_in_group("Danger") or recuperation > 9.9 and area.is_in_group("Mortal") and not Global.door_cutscene:
		if area.is_in_group("Danger"):
			damage(-1)
		elif area.is_in_group("Mortal"):
			damage(-3)
		if Global.player_life <= 0:
			died()
	if area.is_in_group("Jump"):
		if Input.is_action_pressed("jump"):
			velocity.y = -280
		else:
			velocity.y = -210

func _on_Area2D_body_entered(body):
	if recuperation > 9.9 and body.is_in_group("Danger") or recuperation > 9.9 and body.is_in_group("Mortal"):
		damage(-1)
		if Global.player_life <= 0:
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
	dead = true
	velocity.y = -210
	$DiedSFX.playing = true
