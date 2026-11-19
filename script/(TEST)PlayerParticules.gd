extends RigidBody2D

var anim : String

func _ready():
	$AnimatedSprite.play(anim)
