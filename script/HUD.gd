extends CanvasLayer

# down position: x = -27 y = 479
#size down x = 806 y = 55
# up position: x = -27 y = 0
#size up: x = 806 y = 37

var score = 0
func _process(delta):
	$ColorRect/Stars/Life.rect_size.x = 16 * Global.player_life
	if Global.player_life > 0:
		$ColorRect/Stars/Life.visible = true
	elif Global.player_life <= 0:
		$ColorRect/Stars/Life.visible = false
	
	$ColorRect/Power.value = Global.player_power
	
	if Global.player_power >= 3:
		$ColorRect/Power.modulate = Color(10, 10, 10, 1)
	else:
		$ColorRect/Power.modulate = Color(1, 1, 1)
	
	if score < Global.score: score += 10
	$ColorRect/Karma/Label.text = str(score)
