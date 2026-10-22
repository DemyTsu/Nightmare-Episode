extends Control

export(String, FILE, "*.tscn") var scene : String
export var scene_stage = false
export var UI = false
var stage = 1

func _ready():
	Global.background_music = 1
func _process(_delta):
	if Global.boss_defeated:
		stage += 1
		Global.boss_defeated = false
	
	if scene_stage:
		if stage == 1: get_tree().call_deferred("change_scene", "res://scene/Stage_1/Phase1.tscn")
		if stage == 2: get_tree().call_deferred("change_scene", "res://scene/Stage_2/Phase1.tscn")
	if UI:
		if Input.is_action_just_pressed("jump"):
			$fill/Animation.play("transition")
