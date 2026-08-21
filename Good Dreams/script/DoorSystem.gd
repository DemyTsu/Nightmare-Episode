extends Area2D

var door_open = false
var is_loading = false
export(String, FILE, "*.tscn") var area_from_door : String
#export (PackedScene) var area_from_door

func _process(delta):
	if door_open == true and Input.is_action_just_pressed("up"):
		if area_from_door and is_loading == false:
			is_loading = true
			get_tree().call_deferred("change_scene", area_from_door)
			#get_tree().change_scene(area_from_door)
	
func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		door_open = true

func _on_Area2D_body_exited(body):
	if body.is_in_group("Player"):
		door_open = false
