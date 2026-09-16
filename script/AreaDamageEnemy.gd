extends Area2D



func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet"):
		print("acertou na rosca XD")
