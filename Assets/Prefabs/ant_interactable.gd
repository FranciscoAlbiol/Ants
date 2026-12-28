extends Interactable

@onready var interaction_camera: Camera3D = $"../Interaction Camera"

func _ready() -> void:
	pass


func _interact():
	print("Hola soy una hormiga")
	emit_signal("interacting")
	
	interaction_camera.visible = true
	interaction_camera.make_current()

func _stop_interacting():
	emit_signal("stoped_interacting")
