extends KinematicBody2D

var velocity = Vector2.ZERO
#--------------BULLET--------------------------
const bullet = preload("res://scene/Marreta.tscn")
#-------------VARIABLES-----------------------
onready var player = get_tree().get_first_node_in_group("Player")
const fragments = preload("res://scene/Fragments.tscn")

var power = 0 
var life = 2
var recuperation = 10
var dead = false
var chances = 5
var shhoot = 0
export var idle = false

func _ready():
	$AnimatedSprite.visible = true
	randomize()
	
func _physics_process(_delta):
	if not dead: shoot()
	damaged(0.06)
	#------------------IA CENTER-------------------------------------
	#------------------DIRECTION-------------------------------
	power += 0.1 * Global.deltal
	#---------------------------------------------
	shhoot += 0.2 * Global.deltal
	shhoot = clamp(shhoot, 1, 3)
	
	#-----------------RECUPERATION------------------------
	recuperation += 0.1 * Global.deltal
	recuperation = clamp(recuperation, 0, 10)
	#-----------------CHANCES-----------------------------
	chances += 0.1 * Global.deltal
	chances = clamp(chances, 0, 5)
	#------------------MOVEMENT---------------------------
	velocity.y += 08 * Global.deltal
	
	if dead == false:
		if idle == true: velocity.x = 0
		
		if Global.player_life <= 0:
			velocity.x *= 0.87
		
		if is_instance_valid(player):
			if player.global_position.x < self.global_position.x:
				$AnimatedSprite.flip_h = false
				$Position2D.position.x = -8
				
			if player.global_position.x > self.global_position.x:
				$AnimatedSprite.flip_h = true
				$Position2D.position.x = 8
		
		$AnimatedSprite.play("default")
		$AnimatedSprite.frame = round(shhoot)
		
		$AnimatedSprite.stop()
		$CollisionShape2D.disabled = false
	else:
		
		$CollisionShape2D.disabled = true
		
		if velocity.x > 0: $AnimatedSprite.flip_h = false
		if velocity.x < 0: $AnimatedSprite.flip_h = true
		
	
	velocity.x = clamp(velocity.x, -82, 82)
	#------------------VELOCITY--------------------------------
	velocity = move_and_slide_with_snap(velocity, Vector2.UP)

func shoot():
	if not dead and not idle and power > chances:
		shhoot = 3
		#-----------VARIABLES--------------
		var bullet_instance = bullet.instance()
		get_parent().add_child(bullet_instance)
		bullet_instance.position = $Position2D.global_position
		#-----------SYSTEM-----------------
		if $AnimatedSprite.flip_h == false:
			bullet_instance.set_direction(-1)
			shhoot = 1
		else:
			bullet_instance.set_direction(1)
			shhoot = 1
		
		power = 0
		#$AttackSFX.playing = true

func _on_Area2D2_area_entered(area):
		if recuperation > 9.9 and area.is_in_group("Bullet"):
			damage(-1)
			player.juiceCamera()
			Global.score += 500

func damage(damage):
	life += damage
	recuperation = 0
	if life <= 0:
		died()

func died():
	dead = true
	Global.enemies_death += 1
	Global.score += 10000
	for _r in range(8):
		newfragments()
	queue_free()
	
func damaged(_time):
	if recuperation < 9.9:
		$AnimationPlayer.play("damage")


func newfragments():
	#-----------VARIABLES--------------
	var fragments_instance = fragments.instance()
	get_parent().call_deferred("add_child", fragments_instance)
	
	fragments_instance.global_position = $Position2D.global_position
	
	fragments_instance.global_scale.x = rand_range(0.5, 1)
	fragments_instance.global_scale.y = fragments_instance.global_scale.x
	
	fragments_instance.linear_velocity.x = rand_range(-33, 33)
	fragments_instance.linear_velocity.y = rand_range(-333, -123)
	fragments_instance.custom ="mehmoai"
