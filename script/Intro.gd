extends AnimatedSprite

export var particules = false
const particulesload = preload("res://scene/Particules.tscn")

func _process(delta):
	if particules == true:
		for i in range(15):
			var newParticules = particulesload.instance()
			get_parent().add_child(newParticules)
		
		set_process(false) 
