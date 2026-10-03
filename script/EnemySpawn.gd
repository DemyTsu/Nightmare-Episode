extends TileMap

export var enemy_1 = preload("res://scene/Enemies/Enemie.tscn")
export var enemy_2 = preload("res://scene/Enemies/Doodle.tscn")

func _ready():
	for enemys1 in get_used_cells_by_id(0):
		var newEnemie1 = enemy_1.instance()
		add_child(newEnemie1)
		newEnemie1.global_position = map_to_world(enemys1) + Vector2(0, 8)
		set_cellv(enemys1, -1)
	
	for enemys2 in get_used_cells_by_id(1):
		var newEnemie2 = enemy_2.instance()
		add_child(newEnemie2)
		newEnemie2.global_position = map_to_world(enemys2) + Vector2(0, 8)
		set_cellv(enemys2, -1)

