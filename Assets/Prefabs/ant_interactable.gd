extends Interactable



func _ready() -> void:
	pass


func _interact():
	print("Hola soy una hormiga")
	emit_signal("interacting")

func _stop_interacting():
	emit_signal("stoped_interacting")
