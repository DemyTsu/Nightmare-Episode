extends Node2D

var time = 0
var collision_disabled = 0
var animation_time = 0

func _physics_process(_delta):
	collision_disabled -= 0.1
	collision_disabled = clamp(collision_disabled, 0, 10)
	
	if collision_disabled > 4.1 and collision_disabled < 5.1:
		time = 3
		animation_time += 0.2
	else:
		time -= 0.1
		animation_time -= 0.2
		
	time = clamp(time, 0, 3)
	animation_time = clamp(animation_time, 0, 3)
	
	#$KinematicBody2D/Position2D/AnimatedSprite.rotation = animation_time
	$KinematicBody2D/AnimatedSprite.rotation = animation_time
	if time > 0:
		$KinematicBody2D/Area2D/CollisionShape2D.disabled = true
		$KinematicBody2D/CollisionShape2D.disabled = true
		
	elif time == 0:
		$KinematicBody2D/Area2D/CollisionShape2D.disabled = false
		$KinematicBody2D/CollisionShape2D.disabled = false
		

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player") and collision_disabled == 0:
		collision_disabled = 10
