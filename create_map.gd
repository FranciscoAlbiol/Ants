extends GridMap

@export var noise: FastNoiseLite

func _ready() -> void:
	for x in range(-25, 50):
		for z in range(-10, 20):
			if noise.get_noise_2d(x, z) > 0.07:
				set_cell_item(Vector3i(x, 0, z), 0, 0)
			elif noise.get_noise_2d(x, z) > 0:
				set_cell_item(Vector3i(x, 0, z), 1, 0)




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
