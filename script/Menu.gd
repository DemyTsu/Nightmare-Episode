extends Control


const save_path = "user://cartuch.save"

var options = 0
export var scene_options = false
export var stageview = false
export var UI = false

func _ready():
	Global.background_music = 0

func _process(_delta):
	if scene_options: get_tree().change_scene("res://scene/Options.tscn")
	if stageview: get_tree().change_scene("res://scene/StagesIslandsMenu.tscn")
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
			#$UI/Text2.position.y += (0 - $Text2.position.y / 3) * Global.deltal
			#$UI/Text2.scale = lerp($Text2.scale,Vector2(1,1),0.15)
			
			$UI/Text3.modulate = Color(0,0,0)
			#$UI/Text3.position.y += (-5 - $Text3.position.y / 3) * Global.deltal
			#$UI/Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text1.modulate = Color(0,0,0)
			#$UI/Text1.position.y += (5 - $Text1.position.y / 3) * Global.deltal
			#$UI/Text1.scale = lerp($Text1.scale,Vector2(0.5,0.5),0.15)
			
			if Input.is_action_just_pressed("jump"):
				$AnimationPlayer.play("transition(stage)")
				$SoundSelectedSFX.playing = true
		elif options == 1:
			$UI/Text2.modulate = Color(0,0,0)
			#$UI/Text2.position.y += (5 - $Text2.position.y / 3) * Global.deltal
			#$UI/Text2.scale = lerp($Text2.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text3.modulate = Color(1,1,1) #principal
			#$UI/Text3.position.y += (0 - $Text3.position.y / 3) * Global.deltal
			#$UI/Text3.scale = lerp($Text3.scale,Vector2(1,1),0.15)
			
			$UI/Text1.modulate = Color(0,0,0)
			#$UI/Text1.position.y += (-5 - $Text1.position.y / 3) * Global.deltal
			#$UI/Text1.scale = lerp($Text1.scale,Vector2(0.5,0.5),0.15)
			
			if Input.is_action_just_pressed("jump"):
				$AnimationPlayer.play("transition")
				$SoundSelectedSFX.playing = true
		elif options == 2:
			$UI/Text2.modulate = Color(0,0,0)
			#$UI/Text2.position.y += (-5 - $Text2.position.y / 3) * Global.deltal
			#$UI/Text2.scale = lerp($Text2.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text3.modulate = Color(0,0,0)
			#$UI/Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$UI/Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text1.modulate = Color(1,1,1) #principal
			#$UI/Text1.position.y += (0 - $Text1.position.y / 3) * Global.deltal
			#$UI/Text1.scale = lerp($Text1.scale,Vector2(1,1),0.15)
			
			if Input.is_action_just_pressed("jump"):
				load_save()
				$SoundSelectedSFX.playing = true

func load_save():
	pass
