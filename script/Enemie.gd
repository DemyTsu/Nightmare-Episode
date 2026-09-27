extends KinematicBody2D

var velocity = Vector2.ZERO
export var died = false

const speed = 20
var snap_select = Vector2.DOWN * 16

onready var wall_detector := $RayCast2D as RayCast2D

var direction := -1
var impact = 0

func _physics_process(delta):
	if died == false:
		$CollisionShape2Dene.disabled = false
		$RayCast2D.enabled = true
	else:
		$CollisionShape2Dene.disabled = true
		$RayCast2D.enabled = false
		
	if is_on_floor():
		snap_select = Vector2.DOWN * 16
	else:
		snap_select = Vector2.ZERO
	
	if not is_on_floor():
		velocity.y += 10 * Global.deltal
	elif not died:
		velocity.y = 1
	
	if wall_detector.is_colliding():
		direction *= -1
		wall_detector.scale.x *= -1
	
	if direction == 1:
		$AnimatedSprite.flip_h = true
	elif direction == -1:
		$AnimatedSprite.flip_h = false
	velocity.x = direction * speed
	
	if died == false: 
		if is_on_floor():
			impact -= 0.2
			if impact > 0:
				$AnimatedSprite.play("jump")
				$AnimatedSprite.frame = 1
				$AnimatedSprite.stop()
			else:
				$AnimatedSprite.play("walk")
				$AnimatedSprite.speed_scale = 1.5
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
	

func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet") and not died:
		Global.score += 100
		velocity.y = -200
		died = true
	
func _on_VisibilityNotifier2D_screen_exited():
	if died == true:
		queue_free()
