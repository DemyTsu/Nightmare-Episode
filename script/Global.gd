extends Node

var door_id = null
var door_cutscene
var player_life : int = 3
var player_power = 3# : int = 3
var score : int = 0
var deltal = 1
var VHS = false
var options_vhs = 1
var SFX = true
var options_sfx = 0
var mute = false
var options_mute = 0


func _process(delta):
	player_life = clamp(player_life, 0, 3)
	deltal = delta * 60
	
	if options_vhs > 1: options_vhs = 0
	if options_mute > 1: options_mute = 0
	if options_sfx > 1: options_sfx = 0
