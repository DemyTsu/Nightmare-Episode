extends CanvasLayer


var options = 0
export var UI = true
var pause = 0

func _ready():
	Global.background_music = 0

func _process(_delta):
	
	if Global.menu:
		get_tree().paused = true
		if Input.is_action_just_pressed("pause"):
			pause = 1
		pause = clamp(pause, 0, 1)
		
		if pause == 1:
			self.visible = true
			
			if UI == true:
				if Input.is_action_just_pressed("up"):
					options -= 1
					$SoundSelectSFX.playing = true
				if Input.is_action_just_pressed("down"):
					options += 1
					$SoundSelectSFX.playing = true
					
				if options < 0: options = 2
				if options > 2: options = 0
				
				if options == 0:
					$UI/Text2.modulate = Color(1,1,1) #principal
					
					$UI/Text3.modulate = Color(0,0,0)
					
					$UI/Text1.modulate = Color(0,0,0)
					
					if Input.is_action_just_pressed("jump"):
						pause = 0
						$SoundSelectedSFX.playing = true
				
				elif options == 1:
					$UI/Text2.modulate = Color(0,0,0)
					
					$UI/Text3.modulate = Color(1,1,1) #principal
					
					$UI/Text1.modulate = Color(0,0,0)
					
					if Input.is_action_just_pressed("jump"):
						$SoundSelectedSFX.playing = true
					
				elif options == 2:
					$UI/Text2.modulate = Color(0,0,0)
					
					$UI/Text3.modulate = Color(0,0,0)
					
					$UI/Text1.modulate = Color(1,1,1) #principal
					
					if Input.is_action_just_pressed("jump"):
						$SoundSelectedSFX.playing = true
		else:
			self.visible = false
			
			get_tree().paused = false
	else:
		get_tree().paused = false
		
		self.visible = false
