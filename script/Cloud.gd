extends ParallaxLayer


export(float) var scrollx = -3.5
func _process(delta) -> void:
	self.motion_offset.x += scrollx * delta
