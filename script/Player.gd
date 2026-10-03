extends KinematicBody2D
#----------------------
var velocity = Vector2.ZERO
#----------------------
#export var speed_x = 0#19#14
#export var gravity_y = 11
#export var move = true

#export var right_limit_x = 1297
#export var left_limit_x = 0
#export var bottom_limit_y = 7
#export var top_limit_y = -46
export var move = true
#----------------------
var heart_stars : int = 3
var speed_x = 0#19#14
var gravity_y = 11 * 60
var jump_force = 0
var shoot = 0
var change
var snap_select = Vector2.DOWN * 16
var ground
var power = 3
var recuperation = 10
var died = false
var slope_detect
#---------------------
const bullet = preload("res://scene/Bullet.tscn")
#----------------------
func _physics_process(delta):
	#------------FUNCTIONS----------
	animation()
	damaged(0.02)
	if died:
		$CollisionShape2DP.disabled = true
	else:
		$CollisionShape2DP.disabled = false
	#Global.player_life = heart_stars
	#-------------RECUPERATION------
	recuperation += 0.1
	recuperation = clamp(recuperation, 0, 10)
	#-----------KEYS INPUT--------
	var key_right = Input.is_key_pressed(KEY_RIGHT)
	var key_left = Input.is_key_pressed(KEY_LEFT)
	var key_jump = Input.is_action_just_pressed("jump")
	var key_after_puff = Input.is_action_just_released("puff")
	#----------MOVEMENT PLAYER---------------------
	
	if Global.door_cutscene or not move or died:
		if Global.door_cutscene: velocity.y = 440
		if not move:$AnimatedSprite.play("idle")
		if not died: velocity.x = 0
		if Global.door_cutscene:back()
		
	elif not Global.door_cutscene or move or not died:
		if key_right:
			velocity.x += round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == 1:
				$Position2D.position.x *= -1
		if key_left:
			velocity.x -= round(speed_x) * Global.deltal
			if sign($Position2D.position.x) == -1:
				$Position2D.position.x *= -1
		
		if key_right or key_left:
			speed_x += 0.3 #* delta
		else:
			speed_x -= 0.5 #* delta
	
	if shoot <= round(0):
		if speed_x > 23: speed_x = 23
	else:
		if speed_x > 13: speed_x = 13
	if speed_x < 0: speed_x = 0
	
	if velocity.x > 0: 
		$AnimatedSprite.flip_h = false
		$Position2D.position.x = -9
	if velocity.x < 0: 
		$AnimatedSprite.flip_h = true
		$Position2D.position.x = 9
	
	if is_on_floor(): velocity.x *= 0.89
	#--------LIMIT VELOCITY.X--------------
	if velocity.x > 108: velocity.x = 108 #95
	if velocity.x < -108: velocity.x = -108
	if abs(round(velocity.x)) < speed_x * 0.15: velocity.x = 0
	#--------FLOOR----------
	if is_on_floor():
		if not Global.door_cutscene and key_jump and not died:
			if move:
				velocity.y = -220
				snap_select = Vector2.ZERO
				$JumpSFX.playing = true
		jump_force -= 0.7 * Global.deltal
	else:
		velocity.y += gravity_y  * delta
		jump_force = 3
	#--------SHOOT KEY------------------
	if key_after_puff and power >= 0.4 and not died:
		if move:
			shoot()
			shoot = 3
			power -= 1
			$AttackSFX.playing = true
	shoot -= 0.2
	power += 0.02 
	
	shoot = max(shoot, 0)
	power = clamp(power, 0, 3)
	
	Global.player_power = power
	#--------JUMP FORCE-----------------
	if jump_force < 0: jump_force = 0
	#--------MOVE AND SLIDE-----------------
	velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))
	#-----------SLOPE WALL----------------
	if is_on_floor():
		snap_select = Vector2.DOWN * 16
		
		#27º e 45º
		if get_floor_normal().x == 0:
			slope_detect = false
		else:
			slope_detect = true
		
		if get_floor_normal().x <= 45:
			if $AnimatedSprite.flip_h == true: ground = -1
			if $AnimatedSprite.flip_h == false: ground = 1
		if get_floor_normal().x > 45:
			if $AnimatedSprite.flip_h == true: ground = -2
			if $AnimatedSprite.flip_h == false: ground = 2
	else:
		snap_select = Vector2.ZERO
		
	#---------EXPORT--------------------
	
	#---------ROUND POS----------------
	$AnimatedSprite.position.x = round($AnimatedSprite.position.x)
	$AnimatedSprite.position.y = round($AnimatedSprite.position.y)
	#---------CAMERA 2D----------------
	#$Camera2D.limit_right = right_limit_x
	#$Camera2D.limit_left = left_limit_x
	#$Camera2D.limit_bottom = bottom_limit_y
	#$Camera2D.limit_up = top_limit_y
#---------END-----------------
func animation():
	if not died:
		if is_on_floor():
			if jump_force == 0:
				if shoot == 0:
					if abs(round(velocity.x)) > 0:
						$AnimatedSprite.play("walk")
						$AnimatedSprite.speed_scale = abs(round(velocity.x)) * 0.045#0.03
					else:
						if slope_detect:
							$AnimatedSprite.play("idle_angulos")
							if ground == -1: $AnimatedSprite.frame = 0
							elif ground == 1: $AnimatedSprite.frame = 1
							elif ground == -2: $AnimatedSprite.frame = 2
							elif ground == 2: $AnimatedSprite.frame = 3
							$AnimatedSprite.stop()
						else:
							$AnimatedSprite.play("idle")
				else:
					$AnimatedSprite.play("attack")
					$AnimatedSprite.frame = round(shoot)
					$AnimatedSprite.stop()
			else:
				$AnimatedSprite.play("jump")
				$AnimatedSprite.frame = 1#3
				$AnimatedSprite.stop()
		else:
			$AnimatedSprite.play("jump")
			if velocity.y < -120:
				$AnimatedSprite.frame = 0#0
			elif velocity.y < -50:
				$AnimatedSprite.frame = 0#1
			else:
				$AnimatedSprite.frame = 0#2
			$AnimatedSprite.stop()
	else:
		$AnimatedSprite.play("died")
#------------------------------------
func shoot():
	#-----------VARIABLES--------------
	var bullet_instance = bullet.instance()
	get_parent().add_child(bullet_instance)
	bullet_instance.position = $Position2D.global_position
	#-----------SYSTEM-----------------
	if $AnimatedSprite.flip_h == false:
		bullet_instance.set_direction(1)
	else:
		bullet_instance.set_direction(-1)

func front():
	$AnimatedSprite.play("front_back")
	$AnimatedSprite.frame = 1
	$AnimatedSprite.stop()
func back():
	$AnimatedSprite.play("front_back")
	$AnimatedSprite.frame = 0
	$AnimatedSprite.stop()


func _on_Area2D_area_entered(area):
	if recuperation > 9.9 and area.is_in_group("Danger") or recuperation > 9.9 and area.is_in_group("Mortal") and not Global.door_cutscene:
		if area.is_in_group("Danger"):
			damage(-1)
		elif area.is_in_group("Mortal"):
			damage(-3)
		if Global.player_life <= 0:
			died()

func _on_Area2D_body_entered(body):
	if recuperation > 9.9 and body.is_in_group("Danger") or recuperation > 9.9 and body.is_in_group("Mortal"):
		damage(-1)
		if Global.player_life <= 0:
			died()

func damage(damage):
	Global.player_life += damage
	recuperation = 0
	if Global.player_life > 0: $DamageSFX.playing = true

func damaged(time):
	if recuperation < 9.9:
		$AnimatedSprite.visible = false
		yield(get_tree().create_timer(time), "timeout")
		$AnimatedSprite.visible = true
		yield(get_tree().create_timer(time), "timeout")

func died():
	died = true
	velocity.y = -210
	$DiedSFX.playing = true
