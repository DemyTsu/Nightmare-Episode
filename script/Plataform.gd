extends Node2D

export var distance = 192
export var speed = 3
export var right = true
var move_direction

const time = 1
var follow = Vector2.ZERO

func _ready():
	if right:
		move_direction = Vector2.RIGHT * distance
	else:
		move_direction = Vector2.UP * distance
	_start_tween()
	

func _start_tween():
	#var move_direction = Vector2.RIGHT * distance
	var duration = move_direction.length() / float(speed * 16)
	
	print(duration)
	$Tween.interpolate_property(
		self, "follow", Vector2.ZERO, move_direction, duration, Tween.TRANS_LINEAR, Tween.EASE_OUT, time
	)
	
	
	$Tween.interpolate_property(
		self, "follow", move_direction, Vector2.ZERO, duration, Tween.TRANS_LINEAR, Tween.EASE_OUT, duration + time * 2
	)
	$Tween.start()

func _physics_process(_delta: float) -> void:
	$Plataform.position = $Plataform.position.linear_interpolate(follow, 0.05)
