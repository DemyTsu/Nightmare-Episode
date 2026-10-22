extends Area2D

var speed_bullet := 23
onready var player = get_tree().get_first_node_in_group("Player")
var follw
var speed_y := 9
var direction = 1
var forcex = 18#16
var destroyed = null

func collide_with_wall():
	return $RayCastLeft.is_colliding() or $RayCastRight.is_colliding()

func _ready():
	position.y = speed_y * -100

func set_direction(dir):
	direction = dir
	if direction == 1:
		$AnimatedSprite.flip_h = false
	else:
		$AnimatedSprite.flip_h = true
	
func _process(delta):
	
	forcex -= 1.2 * Global.deltal
	#$AnimatedSprite.playing == true
	position.x += speed_bullet * forcex * direction * delta
	if forcex < -10 * Global.deltal:
			queue_free()

func _on_VisibilityNotifier2D_screen_exited():
	queue_free()

