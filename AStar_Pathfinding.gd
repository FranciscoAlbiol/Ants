extends Node

var map : Dictionary[Vector2, int]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Pathfinding(origen : Vector2, destination : Vector2) -> Array:
	var pending : Array[Vector2]
	var visited : Array[Vector2]
	var costs   : Dictionary[Vector2, int]
	var parents : Dictionary[Vector2, Vector2]
	
	
	costs[origen] = 0
	pending.append(origen)
	
	
	while not pending.is_empty():
		var current = pending[0] #valor provisional
		for aux in pending: #saca el que tiene una prioridad mayor
			var currentValue = costs[current] + CalculateHeuristic(current, destination)
			var auxValue = costs[aux] + CalculateHeuristic(aux, destination)
			
			if auxValue < currentValue:
				current = aux
		
		pending.erase(current) #saca current de la lista de pendientes
		visited.append(current) #y lo añade a visitados
		
		if current == destination:
			print("Reached Destination")
			return ReconstructPath(destination, origen, parents)
		
		#lista de vecinos
		var up    = Vector2(current.x, current.y + 1)
		var down  = Vector2(current.x, current.y - 1)
		var left  = Vector2(current.x - 1, current.y)
		var right = Vector2(current.x + 1, current.y)
		
		var neighbours = [up, down, left, right]
		
		for neighbour in neighbours:
			if neighbour not in map:
				continue
			
			var terrainCost = map[neighbour]
			if neighbour not in visited and terrainCost > 0:
				var newCost = costs[current] #+ terrainCost
				if neighbour not in costs or newCost < costs[neighbour]:
					costs[neighbour] = newCost
					parents[neighbour] = current
					if neighbour not in pending:
						pending.append(neighbour)
						#print("Added: ", neighbour)
	
	print("Couldn't reach the destination")
	return []


func CalculateHeuristic(a : Vector2, d :Vector2) -> int :
	return int(abs(a.x - d.x) + abs(a.y - d.y)) #manhatan

func ReconstructPath(destination : Vector2, origin : Vector2, parents : Dictionary[Vector2, Vector2]) -> Array[Vector2]:
	var path : Array[Vector2]
	var current = destination
	path.append(current);

	while current != origin:
		current = parents[current];
		path.append(current);

	path.reverse();
	return path;

	
