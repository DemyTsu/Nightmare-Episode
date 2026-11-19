extends Area2D

export (String, FILE, "*.tscn") var scene : String
export var NoPosition = true
export var NoCameraFixed = true

onready var player = get_tree().get_first_node_in_group("Player")
onready var camera = get_tree().get_first_node_in_group("Camera")

export var playersPosx = 0
export var playersPosy = 0
	
func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		if NoPosition:
			get_tree().change_scene(scene)
		else:
			player.position.x = playersPosx
			player.position.y = playersPosy
