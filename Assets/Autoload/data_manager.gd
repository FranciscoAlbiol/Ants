extends Node
class_name DataManager

@export var personality_data : Dictionary[PersonalityData.Personality, PersonalityData]

func _ready() -> void:
	GameManager.data_manager = self
