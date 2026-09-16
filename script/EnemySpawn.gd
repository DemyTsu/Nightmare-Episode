extends TileMap

export var enemy = preload("res://scene/Enemie.tscn")

func _ready():
	for enemys in get_used_cells_by_id(0):
		var newEnemie = enemy.instance()
		add_child(newEnemie)
		newEnemie.global_position = map_to_world(enemys) + Vector2(0, 8)
		set_cellv(enemys, -1)
