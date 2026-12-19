extends CharacterBody3D
class_name AntMovement

func go_to_position(destination : Vector2) :
	var path = AStarPathfinding.Pathfinding(Vector2(position.x, position.z), destination)
	
	for pos in path:
		print("Next pos: ", pos)
		var tween = get_tree().create_tween()
		tween.tween_property(self, "position", Vector3(pos.x, 2, pos.y), 0.5)
		await tween.finished
