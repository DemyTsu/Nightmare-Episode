extends KinematicBody2D

var velocity = Vector2.ZERO

var tempo : float = 0.0
export var limit_tempo : int = 10
var snap_select = Vector2.DOWN * 8

func _physics_process(delta):
	velocity.y += 10 * Global.deltal
	
	tempo += 0.1
	tempo = clamp(tempo, 0.0, limit_tempo)
	
	if (tempo > 0 and tempo < limit_tempo / 2):
		velocity.x += 9 * Global.deltal
	elif (tempo > limit_tempo / 2 and tempo < limit_tempo):
		velocity.x -= 9 * Global.deltal
	
	$Sprite.global_rotation += velocity.x * 0.005
	
	if tempo == limit_tempo:
		tempo = 0
	velocity.x *= 0.87
	
	velocity.y = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45)).y
