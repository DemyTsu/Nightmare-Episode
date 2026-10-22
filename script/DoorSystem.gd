extends Area2D


var door_open = false
var is_loading = false
export(bool) var cutscene = true
var com : float
export var door_ = true

export(String, FILE, "*.tscn") var area_from_door : String
#export (PackedScene) var area_from_door
var play_open_sfx = true

#func _ready():
#	$CanvasLayer/ColorRect/Animation.play("transition_out")
	
func _process(_delta):
	if door_:
		if Global.enemies_death > Global.enemies_scores and play_open_sfx:
			$OpenDoorSFX.playing = true
			play_open_sfx = false
	
	com = clamp(com, 0, 3)
	if Global.enemies_death > Global.enemies_scores:
		com += 1
		$Sprite.play("default")
		$Sprite.frame = com
	else:
		$Sprite.play("default")
		$Sprite.frame = 0

func _input(_event):
	if door_open and Input.is_action_just_pressed("up") and door_ and Global.player_life > 0: #if door_open and not cutscene and Input.is_action_just_pressed("up"):
		if area_from_door and not is_loading:
			is_loading = true
			Global.door_cutscene = true#cutscene
			#get_tree().change_scene(area_from_door)
			$CanvasLayer/ColorRect/Animation.play("Front")
			

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player") and Global.enemies_death > Global.enemies_scores:
		door_open = true
		if door_: $ColorRect.visible = false

func _on_Area2D_body_exited(body):
	if body.is_in_group("Player"):
		door_open = false
		if door_ : $ColorRect.visible = false

func next_phase():
	if not Global.player_life <= 0:
		Global.door_id = name
		get_tree().call_deferred("change_scene", area_from_door)
	
