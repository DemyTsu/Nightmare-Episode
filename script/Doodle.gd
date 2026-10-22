extends KinematicBody2D

var velocity = Vector2.ZERO
export var died = false

const speed = 15#9
var snap_select = Vector2.DOWN * 16

onready var wall_detector := $RayCast2D as RayCast2D

var direction := -1
var impact = 0
var follow = 1
var tempo = 0
onready var player = get_tree().get_first_node_in_group("Player")

func _physics_process(_delta):
	velocity.y += 10 #* Global.deltal
	
	if is_on_floor():
		velocity.x *= 0.86
		tempo += 0.2
		if tempo >= 5:
			velocity.y = -210
			tempo = 0
			
			follow += 1
			if follow > 2: follow = 1
	else:
		if follow == 1: velocity.x = 70
		if follow == 2: velocity.x = -70
	
	tempo = clamp(tempo, 0, 5)
	follow = clamp(follow, 1, 3)
	
	
	if died == false:
		$CollisionShape2Dene.disabled = false
		$RayCast2D.enabled = true
	else:
		$CollisionShape2Dene.disabled = true
		$RayCast2D.enabled = false
		
	#if is_on_floor():
	#	snap_select = Vector2.DOWN * 16
	#else:
	#	snap_select = Vector2.ZERO
	
	
	if velocity.x > 0:$AnimatedSprite.flip_h = false
	if velocity.x < 0:$AnimatedSprite.flip_h = true
		
	if died == false: 
		if is_on_floor():
			impact -= 0.2
			if impact > 0:
				$AnimatedSprite.play("impact")
				$AnimatedSprite.frame = 0
				$AnimatedSprite.stop()
			else:
				if abs(velocity.x) > 0:
					$AnimatedSprite.play("walk")
					$AnimatedSprite.speed_scale = abs(velocity.x) * 0.04
				else:
					$AnimatedSprite.play("walk")
					$AnimatedSprite.frame = 1
					$AnimatedSprite.stop()
		else:
			impact = 1
			$AnimatedSprite.play("jump")
			$AnimatedSprite.speed_scale = 5
	elif died == true:
		$AnimatedSprite.play("impact")
		$AnimatedSprite.speed_scale = 1.5
	if impact < 0:
		impact = 0
	
	#velocity = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45))
	velocity = move_and_slide(velocity, Vector2.UP)

func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet") and not died:
		Global.score += 100
		Global.enemies_death += 1
		velocity.y = -200
		died = true
		$DamageSFX.playing = true
	
func _on_VisibilityNotifier2D_screen_exited():
	if died == true:
		queue_free()


#func _on_Area2D2_body_entered(body):
#	if body.is_in_group("Player"):
#		follow = true


#func _on_Area2D2_body_exited(body):
#	if body.is_in_group("Player"):
#		follow = false
