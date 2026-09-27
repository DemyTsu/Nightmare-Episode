extends Node2D #Phase.gd

func _ready():
	Global.door_cutscene = false
	
	if Global.door_id:
		var door_node = find_node(Global.door_id)
		if door_node:
			$Player.global_position = door_node.global_position
