extends Control

export(String, FILE, "*.tscn") var scene : String
export var scene_stage = false
export var UI = false

func _process(delta):
	if scene_stage: get_tree().call_deferred("change_scene", scene)
	if UI:
		if Input.is_action_just_pressed("jump"):
			$fill/Animation.play("transition")
