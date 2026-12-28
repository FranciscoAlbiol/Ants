extends CanvasLayer

@export var ant_interact : Interactable

func _ready() -> void:
	$GeneralStats/PersonalityLabel.text = PersonalityData.Personality.keys()[$"..".ant_personality]
	

func feed_ant() :
	ant_interact.feed_ant(10.0)
