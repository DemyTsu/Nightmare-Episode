extends Node2D #Phase.gd

export var next_stage = false 
export(String, FILE, "*.tscn") var scene : String

func _ready():
	Global.door_cutscene = false
	
	if Global.door_id:
		var door_node = find_node(Global.door_id)
		if door_node:
			$Player.global_position = door_node.global_position

func _process(delta):
	if next_stage and Global.next_phase:
		get_tree().call_deferred("change_scene", scene)
