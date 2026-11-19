extends KinematicBody2D

var velocity = Vector2.ZERO

var fall = false
var died = false
var ysprite= 0
var snap_select = Vector2.ZERO
var t = 0

func _ready():
	randomize()
	$AnimatedSprite.play("anim")
	$AnimatedSprite.frame = round(ysprite)
	$AnimatedSprite.stop()

func _physics_process(_delta):
	if fall:
		velocity.y += 10 * Global.deltal
		ysprite += 0.4
		ysprite = clamp(ysprite, 0, 3)
		if not died: $AnimatedSprite.frame = round(ysprite)
		
		if is_on_floor():
			died = true
			deed()
	
	velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))

func _on_Area2D_body_entered(body):
	if body.is_in_group("Player"):
		fall = true
		
func deed():
	t += 0.8
	$AnimatedSprite.play("died")
	$AnimatedSprite.speed_scale = 4
	if t > 15:
		queue_free()
		Global.enemies_death += 1
	


func _on_Area2D2_area_entered(area):
	if area.is_in_group("Mortal"):
		Global.score += 100
		Global.enemies_death += 1
		queue_free()
