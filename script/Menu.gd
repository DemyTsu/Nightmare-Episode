extends Control

var options = 0

func _process(delta):
	if Input.is_action_just_pressed("right"): options += 1
	if Input.is_action_just_pressed("left"): options -= 1
	
	if options > 2: options = 0
	if options < 0: options = 2
	
