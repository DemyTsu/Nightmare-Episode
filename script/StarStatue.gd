extends Area2D

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		if Global.player_life < 3: Global.player_life += 1
		$"1UPheart".playing = true
		set_deferred("monitoring", false)
		self.visible = false


func _on_1UPheart_finished():
	queue_free()
