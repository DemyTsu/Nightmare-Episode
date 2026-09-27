extends Node

var door_id = null
var door_cutscene
var player_life : int = 3
var player_power = 3# : int = 3
var score : int = 0
var deltal = 1
var VHS = true
var SFX = true
var mute = false


func _process(delta):
	player_life = clamp(player_life, 0, 3)
	deltal = delta * 60
