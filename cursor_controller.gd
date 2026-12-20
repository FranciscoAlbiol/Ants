extends Node

const MOUSE_SPEED = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

	
func _physics_process(delta: float) -> void:
	var left_stick_vector = Input.get_vector("Mouse_Left", "Mouse_Right", "Mouse_Up", "Mouse_Down")
	get_viewport().warp_mouse(round(get_viewport().get_mouse_position() + left_stick_vector * MOUSE_SPEED * delta))
	
	if left_stick_vector != Vector2(0,0):
		return
		
	var raycast_result = $RayCast3D.shoot_ray()
	#print(raycast_result)
	if raycast_result != null and raycast_result.collider.is_class("CharacterBody3D"):
		var camera := get_viewport().get_camera_3d()
		if camera == null:
			return

		# Use collider.global_position (or collider.global_position + Vector3(0, 1.0, 0) for chest/center)
		var screen_pos := camera.unproject_position(raycast_result.collider.global_position)
		get_viewport().warp_mouse(screen_pos)
		
