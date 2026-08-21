extends KinematicBody2D
#----------------------
var velocity = Vector2.ZERO
#----------------------
export var speed_x = 14
export var gravity_y = 10
#----------------------
var jump_force = 0
var shoot = 0
var change
#---------------------
const bullet = preload("res://scene/Bullet.tscn")
#----------------------
func _physics_process(delta):
	animation()
	#---------------------------------
	var key_right = Input.is_key_pressed(KEY_RIGHT)
	var key_left = Input.is_key_pressed(KEY_LEFT)
	var key_jump = Input.is_action_just_pressed("jump")
	var key_after_puff = Input.is_action_just_released("puff")
	#---------------------------------
	if key_right:
		velocity.x += round(speed_x)
		if sign($Position2D.position.x) == 1:
			$Position2D.position.x *= -1
	if key_left:
		velocity.x -= round(speed_x)
		if sign($Position2D.position.x) == -1:
			$Position2D.position.x *= -1
	if velocity.x > 0: $AnimatedSprite.flip_h = false
	if velocity.x < 0: $AnimatedSprite.flip_h = true
	
	if is_on_floor(): velocity.x *= 0.87
	#------------------------------------
	if velocity.x > 95: velocity.x = 95
	if velocity.x < -95: velocity.x = -95
	if abs(round(velocity.x)) < speed_x * 0.15: velocity.x = 0
	#---------------------------------
	if not is_on_floor():
		velocity.y += gravity_y
		jump_force = 3
	else:
		velocity.y = 2
		if key_jump: velocity.y -= 220
	#-----------------------------------
	if key_after_puff:
		shoot()
		shoot = 2
	#-------------------------
	shoot -= 0.1
	if shoot < 0: shoot = 0
	#----------------------------------
	velocity = move_and_slide(velocity, Vector2.UP, false, 4, deg2rad(21.9))
	
#-----------------------------------
func animation():
	if is_on_floor():
		if shoot == 0:
			if abs(round(velocity.x)) > 0:
				$AnimatedSprite.play("walk")
				$AnimatedSprite.speed_scale = abs(round(velocity.x)) * 0.04#0.03
			else:
				$AnimatedSprite.play("idle")
		else:
			$AnimatedSprite.play("attack")
			$AnimatedSprite.frame = round(shoot)
			$AnimatedSprite.stop()
	else:
		$AnimatedSprite.play("jump")
		if velocity.y > 30:
			$AnimatedSprite.frame = 2
		elif velocity.y < -150:
			$AnimatedSprite.frame = 1
		elif velocity.y < -60:
			$AnimatedSprite.frame = 0
		$AnimatedSprite.stop()
#------------------------------------
func shoot():
	var bullet_instance = bullet.instance()
	get_parent().add_child(bullet_instance)
	bullet_instance.position = $Position2D.global_position
	if $AnimatedSprite.flip_h == false:
		bullet_instance.set_direction(1)
	else:
		bullet_instance.set_direction(-1)
