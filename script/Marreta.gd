extends Area2D

var speed_bullet := 33
var speed_y := 9
var direction = 1
var forcex = 16
var destroyed = null

func collide_with_wall():
	return $RayCastLeft.is_colliding() or $RayCastRight.is_colliding()

func _ready():
	speed_y -= 162

func set_direction(dir):
	direction = dir
	if direction == 1:
		$AnimatedSprite.flip_h = false
	else:
		$AnimatedSprite.flip_h = true
	
func _process(delta):
	forcex -= 1.2 * Global.deltal
	#gravidad
	position.y += speed_y * delta
	speed_y += 6
	
	position.x += speed_bullet * direction * delta
	$AnimatedSprite.playing == true
	
func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
