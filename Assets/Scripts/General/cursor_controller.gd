extends Node

const MOUSE_SPEED = 400

@export var camera_3d : Camera3D

var following_ant = false
var current_ant : AntMovement = null

func _process(delta: float) -> void:
	if following_ant and current_ant != null:
		camera_3d.reparent(current_ant)
	
	else:
		camera_3d.reparent($"../CameraController")

func _input(event):
	if event is InputEventMouseMotion:
		if following_ant:
			following_ant = false
			if current_ant != null:
				current_ant.set_outline(0.0)
				current_ant = null

	
	
func _physics_process(delta: float) -> void:
	var left_stick_vector = Input.get_vector("Mouse_Left", "Mouse_Right", "Mouse_Up", "Mouse_Down")
	get_viewport().warp_mouse(round(get_viewport().get_mouse_position() + left_stick_vector * MOUSE_SPEED * delta))
	
	if left_stick_vector != Vector2(0,0):
		following_ant = false
		if current_ant != null:
			current_ant.set_outline(0.0)
			current_ant = null
		return
		
	var raycast_result = $RayCast3D.shoot_ray()
	#print(raycast_result)
	if raycast_result != null and raycast_result.collider is AntMovement:
		var camera := get_viewport().get_camera_3d()
		if camera == null:
			return

		var screen_pos := camera.unproject_position(raycast_result.collider.global_position)
		get_viewport().warp_mouse(screen_pos)
		following_ant = true
		current_ant = raycast_result.collider
		current_ant.set_outline(0.1)
		
