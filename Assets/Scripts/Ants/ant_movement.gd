extends CharacterBody3D
class_name AntMovement

var on_its_way = false
@export var outline_shader : ShaderMaterial
var outline_mat: ShaderMaterial

var speed = 400

@export_category("Ant Data")
@export var ant_personality : PersonalityData.Personality

var interactable : Interactable

func _ready() -> void:
	var base_mat = $MeshInstance3D.get_active_material(0)
	if base_mat and base_mat.next_pass is ShaderMaterial:
		var mat_copy = base_mat.duplicate()
		outline_mat = base_mat.next_pass.duplicate()
		mat_copy.next_pass = outline_mat
		$MeshInstance3D.material_override = mat_copy
	
	for child in get_children():
		if child is Interactable:
			interactable = child
	
	#SET PERSONALITY STATS
	var data = GameManager.data_manager.personality_data[ant_personality]
	if data:
		speed = data.walk_speed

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
		tween.tween_property(self, "position", Vector3(pos.x, 2, pos.y), speed)
		await tween.finished
	
	on_its_way = false

func set_outline(width: float) -> void:
	if outline_mat:
		outline_mat.set_shader_parameter("width", width)
		print("Shader set: ", width)
	
