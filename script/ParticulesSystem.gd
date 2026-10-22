extends KinematicBody2D

var velocity = Vector2.ZERO

var posX = 0
var rng = RandomNumberGenerator.new()
func _ready():
	rng.randomize()
	posX = rng.randi_range(-1, 1)

func _physics_process(_delta):
	velocity.y += 30 * Global.deltal
	velocity.x = posX * 50
	
	velocity = move_and_slide(velocity,Vector2.UP)
