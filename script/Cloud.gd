extends Node2D

export(float) var scrollx = -0.1
var duration = 0
export var type = 1

#func ready():

func _process(delta) -> void:
	if type == 1:
		self.motion_offset.x += scrollx * delta
	elif type == 2:
		self.motion_offset.y += scrollx * delta
	elif type == 3:
		self.position.x += scrollx * delta
		if position.x <= 128:
			self.position.x = 128*4
	elif type == 4:
		self.position.y += scrollx * delta
		if position.y >= 128:
			self.position.y = -128
