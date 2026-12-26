extends Interactable
class_name Kitchen

@export var outline_shader : ShaderMaterial
var outline_mat: ShaderMaterial

@export var kitchen_menu : CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var base_mat = $MeshInstance3D.get_active_material(0)
	if base_mat and base_mat.next_pass is ShaderMaterial:
		var mat_copy = base_mat.duplicate()
		outline_mat = base_mat.next_pass.duplicate()
		mat_copy.next_pass = outline_mat
		$MeshInstance3D.material_override = mat_copy


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _set_outline(width : float) :
	if outline_mat:
		outline_mat.set_shader_parameter("width", width)
		print("Shader set in objet: ", width)

func _interact() :
	print("Cocinando")
	kitchen_menu.visible = true
