extends RayCast3D
class_name CursorRaycast

@onready var grid_map: GridMap = $"../../GridMap"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func ant_hovered() -> bool:
	var ray_result = shoot_ray()
	return ray_result.collider.is_class("GridMap")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event): 
	if event.is_action_pressed("ui_accept"):
		shoot_ray()

func shoot_ray():
# here we tell where to raycast is pointing adn from where
	var camera = get_viewport().get_camera_3d()
	
	var mouse_pos = get_viewport().get_mouse_position() 
	var ray_length = 1000
	var from = camera.project_ray_origin(mouse_pos)
	var to = from + camera.project_ray_normal(mouse_pos) * ray_length
	var space_state = get_world_3d().direct_space_state

# here i set params for intersect_ray
	var params = PhysicsRayQueryParameters3D.new()
	params.from = from
	params.to = to
	params.collide_with_areas = true  # Set to true to include Area nodes
	params.collide_with_bodies = true  # Set to true to include PhysicsBody nodes (don't know if necessary)

	var result = space_state.intersect_ray(params)

# here I try to see the result
	if result == { }:
		pass
		
	if result and result.collider and result.collider.is_class("GridMap"):
		var inside_point: Vector3 = result.position - result.normal * 0.05
		var cell: Vector3i = grid_map.local_to_map(grid_map.to_local(inside_point))
		var item_id: int = grid_map.get_cell_item(cell) # -1 if empty
		
		print("Cell: ", cell, " Type: ", item_id)
	else: 
		var ant: CharacterBody3D = result.collider
		print("Selected: ", ant.name, " at ", ant.global_position)

	return result
