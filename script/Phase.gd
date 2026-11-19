extends Node2D #Phase.gd

export var next_stage = false 
export(String, FILE, "*.tscn") var scene : String
export(String, FILE, "*.tscn") var stage : String
export var enemies_number : int = 5
export var show_HUD_score = true
var wait_to_next_sceme = 0
export var background_music = 2
#export var bonusstage = false
export var pause = true

func _ready():
	Global.menu = pause
	Global.background_music = background_music
	
	Global.door_cutscene = false
	Global.enemies_death = 0
	Global.enemies_scores = enemies_number
	Global.hide_HUD_enemie_score = show_HUD_score
	Global.boss_defeated = false
	
	if Global.door_id:
		var door_node = find_node(Global.door_id)
		if door_node:
			$Player.global_position = door_node.global_position

func _process(_delta):
#	Global.bonusstage = bonusstage
	
	if next_stage and Global.next_phase:
		get_tree().call_deferred("change_scene", scene)
		
	if Global.boss_defeated:
		wait_to_next_sceme += 0.2
		if wait_to_next_sceme > 100:
			get_tree().call_deferred("change_scene", stage)
	
	#if Global.boss_defeated or Global.player_life <= 0:
	#	$AudioStreamPlayer.volume_db = -100
	#	$AudioStreamPlayer.autoplay = false
