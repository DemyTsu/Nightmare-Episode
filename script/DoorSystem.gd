extends Area2D


var door_open = false
var is_loading = false
export(bool) var cutscene = true

export(String, FILE, "*.tscn") var area_from_door : String
#export (PackedScene) var area_from_door

func _ready():
	$CanvasLayer/ColorRect/Animation.play("transition_out")

func _input(event):
	if door_open and Input.is_action_just_pressed("up") and Global.player_life > 0: #if door_open and not cutscene and Input.is_action_just_pressed("up"):
		if area_from_door and not is_loading:
			is_loading = true
			Global.door_cutscene = true#cutscene
			#get_tree().change_scene(area_from_door)
			$CanvasLayer/ColorRect/Animation.play("Front")
			

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		door_open = true

func _on_Area2D_body_exited(body):
	if body.is_in_group("Player"):
		door_open = false

func next_phase():
	if not Global.player_life <= 0:
		Global.door_id = name
		get_tree().call_deferred("change_scene", area_from_door)
	
