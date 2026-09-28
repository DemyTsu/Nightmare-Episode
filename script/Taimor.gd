extends KinematicBody2D

var velocity = Vector2.ZERO
#--------------BULLET--------------------------
const bullet = preload("res://scene/Marreta.tscn")
#-------------VARIABLES-----------------------
onready var player = get_tree().get_first_node_in_group("Player")
var power = 0 
var life = 6
var recuperation = 10
var died = false
var chances = 5
export var idle = true

func _ready():
	velocity.y = -210
	
func _physics_process(delta):
	shoot()
	damaged(0.06)
	#------------------IA CENTER-------------------------------------
	#------------------DIRECTION-------------------------------
	var direction = sign(float(round(player.global_position.x - global_position.x ))) * Global.deltal
	power += 0.1
	#-----------------RECUPERATION------------------------
	recuperation += 0.1
	recuperation = clamp(recuperation, 0, 10)
	#-----------------CHANCES-----------------------------
	chances += 0.05
	chances = clamp(chances, 0, 5)
	#------------------MOVEMENT---------------------------
	velocity.y += 08
	
	if died == false:
		if idle == false: velocity.x += direction * 4
		if idle == true: velocity.x = 0
		if velocity.x < 0: 
			$AnimatedSprite.flip_h = false
			$Position2D.position.x = 6
		if velocity.x > 0: 
			$AnimatedSprite.flip_h = true
			$Position2D.position.x = -6
		if idle == false: $AnimatedSprite.play("walk")
		$CollisionShape2D.disabled = false
	else:
		$CollisionShape2D.disabled = true
		
		$AnimatedSprite.play("jump")
		if velocity.x > 0: $AnimatedSprite.flip_h = false
		if velocity.x < 0: $AnimatedSprite.flip_h = true
		
		if velocity.y < -60:
			$AnimatedSprite.frame = 0
		else:
			$AnimatedSprite.frame = 1
		$AnimatedSprite.stop()
	velocity.x = clamp(velocity.x, -82, 82)
	
	$AnimatedSprite.speed_scale = abs(round(velocity.x)) * 0.05
	#------------------VELOCITY--------------------------------
	velocity = move_and_slide_with_snap(velocity, Vector2.UP)

func shoot():
	if not died and not idle and power > chances:
		#-----------VARIABLES--------------
		var bullet_instance = bullet.instance()
		get_parent().add_child(bullet_instance)
		bullet_instance.position = $Position2D.global_position
		#-----------SYSTEM-----------------
		if $AnimatedSprite.flip_h == false:
			bullet_instance.set_direction(1)
		else:
			bullet_instance.set_direction(-1)
		randomize()
		var number = randi() % 4
		power = number
		$AttackSFX.playing = true



func _on_Area2D_area_entered(area):
	if recuperation > 9.9 and area.is_in_group("Bullet"):
		damage(-1)
		chances = 1
		Global.score += 500
	#if area.is_in_group("Mortal"):
	#	position.y = -50
	#	velocity.y = 0

func damage(damage):
	life += damage
	recuperation = 0
	if life <= 0:
		died()
	var direction = sign(player.global_position.x - global_position.x)
	velocity.x = direction * -154

func died():
	died = true
	velocity.y = -210
	Global.score += 10000
	$DefeatSFX.playing = true
	
func damaged(time):
	if recuperation < 9.9:
		$AnimatedSprite.visible = false
		yield(get_tree().create_timer(time), "timeout")
		$AnimatedSprite.visible = true
		yield(get_tree().create_timer(time), "timeout")
