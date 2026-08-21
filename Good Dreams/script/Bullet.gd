extends Area2D

var  speed_bullet := 18
var direction = 1
var forcex = 16

func set_direction(dir):
	direction = dir
	if direction == 1:
		$AnimatedSprite.flip_h = false
	else:
		$AnimatedSprite.flip_h = true
	
func _process(delta):
	forcex -= 1.2
	position.x += speed_bullet *forcex * direction * delta
	if forcex < -10:
		forcex = -10

func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
