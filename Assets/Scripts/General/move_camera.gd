extends CharacterBody3D

@export var speed = 400

func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = Vector3(input_direction.x, 0, input_direction.y) * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
