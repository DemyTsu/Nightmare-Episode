extends Area2D

var speed_bullet := 66#33
var speed_y := 9
var direction = 1
var forcex = 16
var destroyed = null

func collide_with_wall():
	return $RayCastLeft.is_colliding() or $RayCastRight.is_colliding()

func _ready():
	speed_y -= 180#162

func set_direction(dir):
	direction = dir
	if direction == 1:
		$AnimatedSprite.flip_h = false
	else:
		$AnimatedSprite.flip_h = true
	
func _process(delta):
	self.global_rotation += 0.5
	forcex -= 1.2* Global.deltal
	
	position.y += speed_y * delta
	speed_y += 6
	
	position.x += speed_bullet * direction * delta
	
func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
