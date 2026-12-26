extends Node
class_name InventoryManager 

var inventory : Dictionary[String, int] #string se cambiará por un tipo data

func _ready() -> void:
	GameManager.inventory_manager = self

func add_to_inventory(key : String, value : int) :
	if inventory.get(key) == null :
		inventory.get_or_add(key, 0)
		
	inventory[key] += value
	print("Material: ", key, " Cantidad: ", inventory[key])

func remove_to_inventory(key : String, value : int) :
	if inventory.get(key) == null :
		inventory.get_or_add(key, 0)
		
	inventory[key] -= value
	print("Material: ", key, " Cantidad: ", inventory[key])

func check_material(material : String, q : int) -> bool:
	if inventory.get(material) == null :
		return false
	
	return inventory[material] >= q
