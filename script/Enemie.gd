extends KinematicBody2D

var velocity = Vector2.ZERO
export var died = false

const speed = 6#9
var snap_select = Vector2.DOWN * 16

const dpart = preload("res://scene/Enemies/EnemiesParticules.tscn")
const bullet = preload("res://scene/Player/Bullet.tscn")

var direct := -1
var impact = 0
var follow = false
var jump = 0
var dpartdir : float

onready var player = get_tree().get_first_node_in_group("Player")

func _physics_process(_delta):
	
	$AnimatedSprite.global_rotation = get_floor_normal().x
	if died == false:
		$CollisionShape2Dene.disabled = false
	else:
		$CollisionShape2Dene.disabled = true
		
	if is_on_floor():
		if get_floor_normal().x == 0: velocity.y = 0
		snap_select = Vector2.DOWN * 8
	else:
		jump -= 0.01
	
	if not is_on_floor(): velocity.y += 14 * Global.deltal
	
	if not died and follow:
		if player.global_position.x > self.global_position.x:
			velocity.x += speed * Global.deltal
		else:
			velocity.x -= speed * Global.deltal
		
	velocity.x = clamp(velocity.x, -82,82)
	
	if is_on_floor(): 
		if follow:
			velocity.x *= 0.99
		else:
			velocity.x *= 0.87
	
	if velocity.x > 0:$AnimatedSprite.flip_h = false
	if velocity.x < 0:$AnimatedSprite.flip_h = true
		
	if died == false: 
		if is_on_floor():
			impact -= 0.2
			if impact > 0:
				$AnimatedSprite.play("jump")
				if impact > 0.5:
					$AnimatedSprite.frame = 2
				else:
					$AnimatedSprite.frame = 1
				$AnimatedSprite.stop()
			else:
				if abs(round(velocity.x)) > 0:
					$AnimatedSprite.play("walk")
					$AnimatedSprite.speed_scale = abs(velocity.x) * 0.04
				else:
					$AnimatedSprite.play("idle")
					$AnimatedSprite.frame = 0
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
	
	velocity.y = move_and_slide_with_snap(velocity, snap_select, Vector2.UP, true, 4, deg2rad(45)).y
	
	
	jump = clamp(jump, 0, 1)

func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet") and not died:
		velocity.y = -200
		died = true
		
		player.zoomCamera()
		Global.enemies_death += 1
		dead()
	
	if area.is_in_group("Mortal") and not died:
		died = true
		
		player.zoomCamera()
		Global.enemies_death += 1
		dead()
	
func _on_VisibilityNotifier2D_screen_exited():
	if died == true:
		queue_free()


func _on_Area2D2_body_entered(body):
	if body.is_in_group("Player"):
		follow = true

func _on_Area2D2_body_exited(body):
	if body.is_in_group("Player"):
		follow = false

func dead():
	var dpart_instance = dpart.instance()
	var bullet_instance = bullet.instance()
	
	get_parent().call_deferred("add_child", dpart_instance)
	
	dpart_instance.global_position = self.global_position
	
	dpart_instance.linear_velocity.x = velocity.x
	
	dpart_instance.anim = "starly"
	
	queue_free()
