extends KinematicBody2D

var velocity = Vector2.ZERO
#--------------BULLET--------------------------
const bullet = preload("res://scene/Marreta.tscn")
#-------------VARIABLES-----------------------
onready var player = get_tree().get_first_node_in_group("Player")
var power = 0 
var life = 6
var recuperation = 10
var dead = false
var chances = 5
var shhoot = 0
export var idle = true

func _ready():
	velocity.y = -210
	$AnimatedSprite.visible = true
	
func _physics_process(delta):
	if not dead: shoot()
	damaged(0.06)
	#------------------IA CENTER-------------------------------------
	#------------------DIRECTION-------------------------------
	#var direction = sign(float(round(player.global_position.x - global_position.x ))) * Global.deltal
	power += 0.1
	#---------------------------------------------
	shhoot -= 0.2#0.1
	shhoot = clamp(shhoot, 0, 3)
	
	#-----------------RECUPERATION------------------------
	recuperation += 0.1
	recuperation = clamp(recuperation, 0, 10)
	#-----------------CHANCES-----------------------------
	chances += 0.1#0.05
	chances = clamp(chances, 0, 5)
	#------------------MOVEMENT---------------------------
	velocity.y += 08
	
	if dead == false:
		if idle == false:
			if player.global_position.x > self.global_position.x:
				velocity.x += 4
			else:
				velocity.x -= 4
		if idle == true: velocity.x = 0
		if Global.player_life <= 0:
			velocity.x *= 0.87
		if velocity.x < 0: 
			$AnimatedSprite.flip_h = false
			$Position2D.position.x = -6
		if velocity.x > 0: 
			$AnimatedSprite.flip_h = true
			$Position2D.position.x = 6
		if idle == false:
			if abs(round(velocity.x)) > 0:
				if round(shhoot) < 1:
					$AnimatedSprite.play("walk")
				else:
					$AnimatedSprite.play("attack")
					$AnimatedSprite.frame = round(shhoot) - 1
					$AnimatedSprite.stop()
			else:
				$AnimatedSprite.play("stand")
				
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
	if not dead and not idle and power > chances:
		shhoot = 3
		#-----------VARIABLES--------------
		var bullet_instance = bullet.instance()
		get_parent().add_child(bullet_instance)
		bullet_instance.position = $Position2D.global_position
		#-----------SYSTEM-----------------
		if $AnimatedSprite.flip_h == false:
			bullet_instance.set_direction(-1)
			shhoot = 3
		else:
			bullet_instance.set_direction(1)
			shhoot = 3
		randomize()
		var number = randi() % 4
		power = number
		$AttackSFX.playing = true



func _on_Area2D_area_entered(area):
	if recuperation > 9.9 and area.is_in_group("Bullet"):
		damage(-1)
		#chances = 1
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
	dead = true
	velocity.y = -210
	Global.score += 10000
	$DefeatSFX.playing = true
	Global.boss_defeated = true
	
func damaged(time):
	if recuperation < 9.9:
		$AnimationPlayer.play("damage")
