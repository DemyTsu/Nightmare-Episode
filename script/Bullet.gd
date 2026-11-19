extends Area2D

var speed_bullet := 0.5#23
onready var player = get_tree().get_first_node_in_group("Player")
var follw
var speed_y := 9
var direction : int
var forcex = 13#16
var destroyed = null

func collide_with_wall():
	return $RayCastLeft.is_colliding() or $RayCastRight.is_colliding()

func set_direction(dir):
	direction = dir
	if direction == 1:
		$AnimatedSprite.flip_h = false
	else:
		$AnimatedSprite.flip_h = true
	
func _physics_process(_delta):
	print(direction)
	
	if $AnimatedSprite.flip_h:
		$AnimatedSprite.global_rotation -= 0.5
	else:
		$AnimatedSprite.global_rotation += 0.5
	
	forcex -= 0.8 * Global.deltal
	
	position.x += speed_bullet * forcex * direction * Global.deltal
	if forcex < -10:
		queue_free()

func _on_VisibilityNotifier2D_screen_exited():
	queue_free()



#func _on_Area2D_body_entered(body):
#	if body.is_in_group("Danger"):
#		body.dpartdir = direction * -132
