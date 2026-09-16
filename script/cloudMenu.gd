extends ParallaxLayer

export var scroll = -0.1

func _process(delta) -> void:
	motion_offset.x += scroll
