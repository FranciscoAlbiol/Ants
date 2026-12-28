extends CharacterBody3D
class_name CameraController

@export var speed = 25

var _velocity := Vector3.ZERO

func camera_zoom(zoom_in : bool) :
	if zoom_in:
		self.position.z -= 10
		self.position.y -= 10
	
	else:
		self.position.z += 10
		self.position.y += 10

func _process(delta):
	if Input.is_action_pressed("ui_right"):
		self.rotation.y += 0.07
	
	elif Input.is_action_pressed("ui_left"):
		self.rotation.y -= 0.07
	

func move_camera(input_direction, delta):
	var basis_ref = self
	var yaw_basis = Basis(Vector3.UP, basis_ref.global_rotation.y)

	# input_vec.y is typically -1 for forward/up; flip sign if your Input Map is inverted
	var wish_dir = (yaw_basis * Vector3(input_direction.x, 0.0, input_direction.y))
	if wish_dir.length_squared() > 1.0:
		wish_dir = wish_dir.normalized()

	var target_vel = wish_dir * speed
	_velocity = _velocity.lerp(target_vel, clampf(10 * delta, 0.0, 1.0))
	global_position += _velocity * delta

func get_camera_relative_move_dir(input_vec: Vector2) -> Vector3:
	var forward = global_transform.basis.z
	
	forward.y = 0.0
	if forward.length_squared() < 0.0001:
		forward = Vector3.FORWARD
	else:
		forward = forward.normalized()

	var right = global_transform.basis.x
	right.y = 0.0
	if right.length_squared() < 0.0001:
		right = Vector3.RIGHT
	else:
		right = right.normalized()

	var move_dir = right * input_vec.x + forward * (-input_vec.y)
	if move_dir.length_squared() > 1.0:
		move_dir = move_dir.normalized()
	
	print (move_dir)
	return move_dir

func set_camera_as_active():
	$Camera3D.make_current()
