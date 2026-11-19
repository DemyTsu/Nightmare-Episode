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
var limit_speed = 48#28
var limit_velocityx : int = 290
#---------------------
const bullet = preload("res://scene/Bullet.tscn")
#----------------------
export var jump = false
onready var anim : AnimatedSprite = $AnimatedSprite

func _ready():
	$AnimatedSprite.visible = true

func _physics_process(_delta):
	#-------------FUNCTIONS---------------------
	animation()
	#------------KEYS--------------------------
	var key_right = Input.get_action_strength("right")
	var key_left = Input.get_action_strength("left")
	#var key_jump = Input.is_action_just_pressed("jump")
	#var key_after_puff = Input.is_action_just_released("puff")
	#var key_run = Input.get_action_strength("run")
	#----------MOVEMENT PLAYER---------------------
	
	if key_right:
		velocity.x += round(speed_x) * Global.deltal
	if key_left:
		velocity.x -= round(speed_x) * Global.deltal
	if Input.is_action_pressed("down"):
		velocity.y += round(speed_x) * Global.deltal
	if Input.is_action_pressed("up"):
		velocity.y -= round(speed_x) * Global.deltal
		
	if key_right or key_left or Input.is_action_pressed("up") or Input.is_action_pressed("down"):
		speed_x += 0.8
	else:
		speed_x -= 1.3
	
	if speed_x > limit_speed: speed_x = limit_speed
	if speed_x < 8: speed_x = 8
	
	if round(velocity.x) > 0: 
		anim.flip_h = false
	
	elif round(velocity.x) < 0: 
		anim.flip_h = true
	
	velocity.x *= 0.90
	velocity.y *= 0.90
	
	
	limit_velocityx = clamp(limit_velocityx, 32, 199)
	
	velocity.x = clamp(velocity.x, -limit_velocityx, limit_velocityx)
	velocity.y = clamp(velocity.y, -limit_velocityx, limit_velocityx)
	
	if abs(round(velocity.x)) < speed_x * 0.2: velocity.x = 0
	
	#--------JUMP FORCE-----------------
	if jump_force < 0: jump_force = 0
	#--------MOVE AND SLIDE-----------------
	velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))
	#-----------SLOPE WALL----------------
	if is_on_floor():
		#snap_select = Vector2.DOWN * 16
		
		#27º e 45º
		if get_floor_angle() > 1:
			velocity.x -= speed_x * 0.5
		elif get_floor_angle() < -1:
			velocity.x += speed_x * 0.5
		
		if get_floor_normal().x == 0:
			slope_detect = false
		else:
			slope_detect = true
		
	else:
		snap_select = Vector2.ZERO
		
	#---------EXPORT--------------------
	
	#---------ROUND POS----------------
	anim.position.x = round(anim.position.x)
	anim.position.y = round(anim.position.y)
	#---------CAMERA 2D----------------
func animation():
	var acce : bool
	if Input.get_action_strength("right") and round(velocity.x) < 0 or Input.get_action_strength("left") and round(velocity.x) > 0:
		acce = true
		speed_x = 8.0
	else:
		acce = false
	
	if abs(velocity.x) > 0:
		anim.frame = 1
	else:
		anim.frame = 0
