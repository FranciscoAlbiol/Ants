extends GridMap

@export var noise: FastNoiseLite

var map : Dictionary[Vector2, int] #pos / cost

func _ready() -> void:
	for x in range(-25, 50):
		for z in range(-10, 20):
			if noise.get_noise_2d(x, z) > 0.07:
				set_cell_item(Vector3i(x, 0, z), 0, 0)
				map.get_or_add(Vector2(x, z), -1)
			else:
				set_cell_item(Vector3i(x, 0, z), 1, 0)
				map.get_or_add(Vector2(x, z), 1)
	
	print("Camino: ", AStarPathfinding.Pathfinding(Vector2(0,0), Vector2(0, 4), map))



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
