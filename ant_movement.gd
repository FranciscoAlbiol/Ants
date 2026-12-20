extends CharacterBody3D
class_name AntMovement

@export var DEBUG_destination : Vector2
var on_its_way = false

func _ready() -> void:
	#go_to_position(DEBUG_destination)
	pass

func _process(delta: float) -> void:
	if not on_its_way:
		var random_destination = Vector2(randi_range(1, 69), randi_range(1, 29))
		await go_to_position(random_destination)

func go_to_position(destination : Vector2) :
	var path = AStarPathfinding.Pathfinding(Vector2(position.x, position.z), destination)
	on_its_way = true
	for pos in path:
		#print("Next pos: ", pos)
		var tween = get_tree().create_tween()
		tween.tween_property(self, "position", Vector3(pos.x, 2, pos.y), 0.5)
		await tween.finished
	
	on_its_way = false
