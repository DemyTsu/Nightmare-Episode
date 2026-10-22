extends KinematicBody2D

var frame  = 0

func _process(_delta):
	frame -= 0.1
	frame = clamp(frame, 0, 2)
	
	$AnimatedSprite.frame = round(frame)

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		frame = 2
