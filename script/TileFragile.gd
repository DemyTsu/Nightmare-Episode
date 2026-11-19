extends KinematicBody2D


const fragments = preload("res://scene/Fragments.tscn")
onready var player = get_tree().get_first_node_in_group("Player")

func _ready():
	randomize()

func newfragments():
	#-----------VARIABLES--------------
	var fragments_instance = fragments.instance()
	get_parent().call_deferred("add_child", fragments_instance)
	
	fragments_instance.global_position = $Position2D.global_position
	
	fragments_instance.global_scale.x = rand_range(0.5, 1)
	fragments_instance.global_scale.y = fragments_instance.global_scale.x
	
	fragments_instance.linear_velocity.x = rand_range(-33, 33)
	fragments_instance.linear_velocity.y = rand_range(-133, -123)
	
	fragments_instance.custom ="default"
	
func _on_Area2D_area_entered(area):
	if area.is_in_group("Bullet"):
		$AudioStreamPlayer2D.playing = true
		for _r in range(4):
			newfragments()
			player.juiceCamera()
		queue_free()
