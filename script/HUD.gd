extends CanvasLayer

# down position: x = -27 y = 479
#size down x = 806 y = 55
# up position: x = -27 y = 0
#size up: x = 806 y = 37

var score = 0


func _process(_delta):
	#----------------------------------
	$ColorRect/Stars/Life.rect_size.x = 16 * Global.player_life
	if Global.player_life > 0:
		$ColorRect/Stars/Life.visible = true
	elif Global.player_life <= 0:
		$ColorRect/Stars/Life.visible = false
	#----------------------------------------
	$ColorRect/Power/Power.value = Global.player_power
	
	if Global.player_power >= 3:
		$ColorRect/Power/Power/AnimationPlayer.play("piscano")
	else:
		$ColorRect/Power/Power.modulate = Color(1, 1, 1)
	
	if score < Global.score: score += 10
	$ColorRect/Karma/Label.text = str(score)
	
	#----------------------------------------
	if Global.enemies_death > Global.enemies_scores:
		$ColorRect/TextureRect2/Enemies/Label.modulate = Color(1, 1, 1)
		all_enemie()
	else:
		$ColorRect/TextureRect2/Enemies/Label.modulate = Color(0, 0, 0)
	if not Global.hide_HUD_enemie_score:
		$ColorRect/TextureRect2/Enemies/Label.text = "NONE"
	else:
		$ColorRect/TextureRect2/Enemies/Label.text = str(Global.enemies_death) + "-" + (str(Global.enemies_scores + 1))
	
	#----------------------------------------

func all_enemie():
	$ColorRect/TextureRect2/Enemies/Label/AnimationPlayer.play("anim")
	
