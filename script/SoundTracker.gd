extends Node2D

var play = 0
func _ready():
	$Stage_1.volume_db = -80
	$Physical.volume_db = -80

func _process(_delta):
	play += 0.1
	if play >= 2: play = 0
	
	if play < 1: 
		$Physical.stream_paused = true
		$Stage_1.stream_paused = true
	else: 
		$Physical.stream_paused = false
		$Stage_1.stream_paused = false
	
	if Global.background_music == 2:
		$Stage_1.volume_db = 0
		$Physical.volume_db = -80
	elif Global.background_music == 3:
		$Stage_1.volume_db = -80
		$Physical.volume_db = 0
	else:
		$Stage_1.volume_db = -80
		$Physical.volume_db = -80
