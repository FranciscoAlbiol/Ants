extends Button

@export var recipe : Recipe

func _ready() -> void:
	GameManager.inventory_manager.add_to_inventory("Caca", 20)
	GameManager.inventory_manager.add_to_inventory("Pis", 20)

func _on_pressed() -> void:
	for ingredient in recipe.ingredients :
		if not GameManager.inventory_manager.check_material(ingredient, recipe.ingredients[ingredient]) :
			
			return
	
	print("Se ha cocinado")
