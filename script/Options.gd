extends Control


var options = 0
var VHS : int
var SFX  : int
var music : int
export var UI = false
export var scene_options = false

func _process(delta):
	if scene_options:
		get_tree().change_scene("res://scene/Menu.tscn")
	
	if Global.options_vhs < 1:#if VHS < 1:
		Global.VHS = true
		$UI/Text2.text = "VHS $"
	if Global.options_vhs > 0:#VHS > 0:
		Global.VHS = false
		$UI/Text2.text = "VHS %"
	
	if Global.options_sfx < 1:#SFX < 1:
		Global.SFX = true
		$UI/Text1.text = "SFX $"
	if Global.options_sfx > 0:#SFX > 0:
		Global.SFX = false
		$UI/Text1.text = "SFX %"
	
	if Global.options_mute < 1:#music < 1:
		Global.mute = true
		$UI/Text3.text = "Music $"
	if Global.options_mute > 0:#music > 0:
		Global.mute = false
		$UI/Text3.text = "Music %"
	
	if UI == true:
		if Input.is_action_just_pressed("up"):
			options -= 1
			$SoundSelectSFX.playing = true
		if Input.is_action_just_pressed("down"):
			options += 1
			$SoundSelectSFX.playing = true
			
		if options < 0: options = 3
		if options > 3: options = 0
		#if VHS > 1: VHS = 0
		#if SFX > 1: SFX = 0
		#if music > 1: music = 0
		 
		if options == 0:
			$UI/Text2.modulate = Color(1,1,1) #principal
			#$Text2.position.y += (0 - $Text2.position.y / 3) * Global.deltal
			#$Text2.scale = lerp($Text2.scale,Vector2(1,1),0.15)
			
			$UI/Text3.modulate = Color(0,0,0)
			#$Text3.position.y += (-5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text1.modulate = Color(0,0,0)
			#$Text1.position.y += (5 - $Text1.position.y / 3) * Global.deltal
			#$Text1.scale = lerp($Text1.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text4.modulate = Color(0,0,0)
			#$Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			if Input.is_action_just_pressed("jump"):
				Global.options_vhs += 1#VHS += 1
				$SoundSelectedSFX.playing = true
		elif options == 1:
			$UI/Text2.modulate = Color(0,0,0)
			#$Text2.position.y += (5 - $Text2.position.y / 3) * Global.deltal
			#$Text2.scale = lerp($Text2.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text3.modulate = Color(1,1,1) #principal
			#$Text3.position.y += (0 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(1,1),0.15)
			
			$UI/Text1.modulate = Color(0,0,0)
			#$Text1.position.y += (-5 - $Text1.position.y / 3) * Global.deltal
			#$Text1.scale = lerp($Text1.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text4.modulate = Color(0,0,0)
			#$Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			if Input.is_action_just_pressed("jump"):
				Global.options_mute += 1#music += 1
				$SoundSelectedSFX.playing = true
		elif options == 2:
			$UI/Text2.modulate = Color(0,0,0)
			#$Text2.position.y += (-5 - $Text2.position.y / 3) * Global.deltal
			#$Text2.scale = lerp($Text2.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text3.modulate = Color(0,0,0)
			#$Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text1.modulate = Color(1,1,1) #principal
			#$Text1.position.y += (0 - $Text1.position.y / 3) * Global.deltal
			#$Text1.scale = lerp($Text1.scale,Vector2(1,1),0.15)
			
			$UI/Text4.modulate = Color(0,0,0)
			#$Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			if Input.is_action_just_pressed("jump"):
				Global.options_sfx += 1#SFX += 1
				$SoundSelectedSFX.playing = true

		elif options == 3:
			$UI/Text2.modulate = Color(0,0,0)
			#$Text2.position.y += (-5 - $Text2.position.y / 3) * Global.deltal
			#$Text2.scale = lerp($Text2.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text3.modulate = Color(0,0,0)
			#$Text3.position.y += (5 - $Text3.position.y / 3) * Global.deltal
			#$Text3.scale = lerp($Text3.scale,Vector2(0.5,0.5),0.15)
			
			$UI/Text1.modulate = Color(0,0,0)
			#$Text1.position.y += (0 - $Text1.position.y / 3) * Global.deltal
			#$Text1.scale = lerp($Text1.scale,Vector2(1,1),0.15)
			
			$UI/Text4.modulate = Color(1,1,1) #principal
			#$Text1.position.y += (0 - $Text1.position.y / 3) * Global.deltal
			#$Text1.scale = lerp($Text1.scale,Vector2(1,1),0.15)
			
			if Input.is_action_just_pressed("jump"):
				$fill/Animation.play("transition")
				$SoundSelectedSFX.playing = true
