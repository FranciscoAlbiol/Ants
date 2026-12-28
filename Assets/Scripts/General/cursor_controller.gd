extends Node

const MOUSE_SPEED = 25

@export var camera_3d : Camera3D
@export var camera_controller: CameraController

var following_ant = false
var current_ant : AntMovement = null
var current_interactable : Interactable = null
var ignore_next_mouse_motion = false

func _ready() -> void:
	var viewport = get_viewport()
	viewport.warp_mouse(viewport.get_visible_rect().size * 0.5)
	print(viewport.get_mouse_position())

func _process(_delta: float) -> void:
	if camera_3d == null:
		return

	var desired_parent: Node = current_ant if (following_ant and is_instance_valid(current_ant)) else self
	if desired_parent != null and camera_3d.get_parent() != desired_parent:
		camera_controller.reparent(desired_parent)

#ESTO SE QUITARÁ CUANDO AÑADA EL MANDO
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if ignore_next_mouse_motion:
			ignore_next_mouse_motion = false
			return

		if following_ant:
			clear_follow()

func _physics_process(delta: float) -> void:
	var viewport = get_viewport()
	var left_stick_vector = Input.get_vector("Mouse_Left", "Mouse_Right", "Mouse_Up", "Mouse_Down")
	var right_stick_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if Input.is_action_just_pressed("ui_up"):
		camera_controller.camera_zoom(true)
	elif Input.is_action_just_pressed("ui_down"):
		camera_controller.camera_zoom(false)
	
	if current_interactable != null and Input.is_action_just_pressed("ui_accept") :
		current_interactable._interact()
	
	if current_interactable != null and Input.is_action_just_pressed("ui_cancel") :
		current_interactable._stop_interacting()
		camera_controller.set_camera_as_active()
	
	
	if right_stick_vector != Vector2.ZERO:
		clear_follow()
		return
		
	if left_stick_vector != Vector2.ZERO:
		camera_controller.move_camera(left_stick_vector, delta)
		clear_follow()
		var next_pos = (viewport.get_mouse_position() + left_stick_vector * MOUSE_SPEED * delta).round()
		warp_mouse(viewport, next_pos)
		return

	var raycast_result = $RayCast3D.shoot_ray()
	if raycast_result != null and not raycast_result.is_empty():
		var collider: Object = raycast_result.get("collider")
		if collider is Interactable:
			if current_interactable != collider:
				set_outlined_object(collider)
				var active_cam = viewport.get_camera_3d()
				
				var screen_pos = active_cam.unproject_position(collider.global_position)
				warp_mouse(viewport, screen_pos)
				
		elif collider is AntMovement:
			var ant: AntMovement = collider
			var active_cam = viewport.get_camera_3d()
			if active_cam == null:
				return

			if current_ant != ant:
				set_outlined_ant(ant)

			following_ant = true
			var screen_pos = active_cam.unproject_position(ant.global_position)
			warp_mouse(viewport, screen_pos)
			#return
		
		
			

	if not following_ant and current_ant != null:
		set_outlined_ant(null)

func warp_mouse(viewport: Viewport, pos: Vector2) -> void:
	var current_pos = viewport.get_mouse_position()
	if current_pos.distance_to(pos) < 1.5:
		return
	ignore_next_mouse_motion = true
	viewport.warp_mouse(pos)

func set_outlined_ant(ant: AntMovement) -> void:
	if current_ant != null:
		current_ant.set_outline(0.0)
		
	current_ant = ant
	if current_ant != null:
		current_ant.set_outline(0.1)
		current_interactable = current_ant.interactable
	
	

func set_outlined_object(obj: Interactable) -> void:
	if current_interactable != null:
		current_interactable._set_outline(0.0)
	
	current_interactable = obj
	if current_interactable != null:
		current_interactable._set_outline(0.1)

func clear_follow() -> void:
	following_ant = false
	set_outlined_ant(null)
	set_outlined_object(null)
