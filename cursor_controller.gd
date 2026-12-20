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
	
	#if $RayCast3D.ant_hovered():
	#	print("Hovering ant")
