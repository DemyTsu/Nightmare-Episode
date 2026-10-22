extends KinematicBody2D

var velocity = Vector2.ZERO
export var died = false

const speed = 15#9
var snap_select = Vector2.DOWN * 16

#onready var wall_detector := $RayCast2D as RayCast2D

var direct := -1
var impact = 0
var follow
onready var player = get_tree().get_first_node_in_group("Player")

func _physics_process(_delta):
	#var direction = sign(float(round(player.global_position.x - global_position.x ))) * Global.deltal
	
	if died == false:
		$CollisionShape2Dene.disabled = false
		#$RayCast2D.enabled = true
	else:
		$CollisionShape2Dene.disabled = true
		#$RayCast2D.enabled = false
		
	if is_on_floor():
		snap_select = Vector2.DOWN * 16
	else:
		snap_select = Vector2.ZERO
	
	if not is_on_floor(): velocity.y += 14 * Global.deltal
	
	if not died and follow:
		if player.global_position.x > self.global_position.x:
			velocity.x += speed
		else:
			velocity.x -= speed
	velocity.x = clamp(velocity.x, -68, 68)
	if is_on_floor(): velocity.x *= 0.90
	
	if velocity.x > 0:$AnimatedSprite.flip_h = false
	if velocity.x < 0:$AnimatedSprite.flip_h = true
		
	if died == false: 
		if is_on_floor():
			impact -= 0.2
			if impact > 0:
				$AnimatedSprite.play("jump")
				$AnimatedSprite.frame = 1
				$AnimatedSprite.stop()
			else:
				if abs(round(velocity.x)) > 0:
					$AnimatedSprite.play("walk")
					$AnimatedSprite.speed_scale = abs(velocity.x) * 0.04
				else:
					$AnimatedSprite.play("walk")
					$AnimatedSprite.frame = 1
					$AnimatedSprite.stop()
		else:
			impact = 1
			$AnimatedSprite.play("jump")
			$AnimatedSprite.frame = 0
			$AnimatedSprite.stop()
	elif died == true:
		$AnimatedSprite.play("died")
		$AnimatedSprite.speed_scale = 1.5
	if impact < 0:
		impact = 0
	
	velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))
	#deg3rad(45)

func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet") and not died:
		Global.score += 100
		Global.enemies_death += 1
		velocity.y = -200
		died = true
		$DamageSFX.playing = true
	if area.is_in_group("Mortal") and not died:
		Global.score += 100
		Global.enemies_death += 1
		died = true
		$DamageSFX.playing = true
	
func _on_VisibilityNotifier2D_screen_exited():
	if died == true:
		queue_free()


func _on_Area2D2_body_entered(body):
	if body.is_in_group("Player"):
		follow = true


func _on_Area2D2_body_exited(body):
	if body.is_in_group("Player"):
		follow = false
