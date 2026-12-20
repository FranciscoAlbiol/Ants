extends GridMap

@export var noise: FastNoiseLite

func _ready() -> void:
	for x in range(0, 70):
		for z in range(0, 30):
			if noise.get_noise_2d(x, z) > 0.07:
				set_cell_item(Vector3i(x, 0, z), 0, 0)
				AStarPathfinding.map.get_or_add(Vector2(x, z), -1)
			else:
				set_cell_item(Vector3i(x, 0, z), 1, 0)
				AStarPathfinding.map.get_or_add(Vector2(x, z), 1)
