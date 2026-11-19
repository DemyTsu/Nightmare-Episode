extends RigidBody2D

var custom : String
func _process(_delta):
	$Sprite.global_rotation += 0.5
	$Sprite.play(custom)

func _on_VisibilityNotifier2D_screen_exited():
	queue_free()
