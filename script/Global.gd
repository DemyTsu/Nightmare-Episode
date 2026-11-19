extends Node

var door_id
var door_cutscene
var player_life = 3# : int = 3
var player_power = 3# : int = 3
var score : int = 0

#-----------------------
var deltal = 1
var delt = 1
#-----------------------

var VHS = false
var options_vhs = 1
var SFX = true
var options_sfx = 0
var mute = false
var options_mute = 0
var enemies_scores = 0
var enemies_death = 0
var hide_HUD_enemie_score = false
var boss_defeated = false
var bonusstage = false
var background_music : int

var menu = false

func _process(_delta):
	player_life = clamp(player_life, 0, 3)
	player_power = clamp(player_power, 0, 3)
	
	if options_vhs > 1: options_vhs = 0
	if options_mute > 1: options_mute = 0
	if options_sfx > 1: options_sfx = 0

func _physics_process(delta: float) -> void:
	deltal = delta * 60
