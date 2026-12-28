extends Interactable

@onready var interaction_camera: Camera3D = $"../Interaction Camera"

@onready var ant_ui: CanvasLayer = $"../AntUI"
@onready var happy_bar: ProgressBar = $"../AntUI/GeneralStats/HappinessBar/HappyBar"
@onready var hunger_bar: ProgressBar = $"../AntUI/GeneralStats/HungerMeter/HungerBar"


func _ready() -> void:
	pass


func _interact():
	print("Hola soy una hormiga")
	emit_signal("interacting")
	ant_ui.visible = true
	
	interaction_camera.visible = true
	interaction_camera.make_current()

func _stop_interacting():
	emit_signal("stoped_interacting")
	ant_ui.visible = false

func give_happiness(add : float) :
	happy_bar.value += add

func feed_ant(feed_value : float) :
	hunger_bar.value += feed_value
	
