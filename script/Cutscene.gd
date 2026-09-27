extends Node2D

export(String, FILE, "*.tscn") var phase : String
export var go_phase = false

func next_phase():
	return go_phase == true

func _process(delta):
	if next_phase():
		get_tree().call_deferred("change_scene", phase)
