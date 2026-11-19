extends Node

export (String, FILE, "*.tscn") var scene : String

func intro():
	get_tree().change_scene(scene)

