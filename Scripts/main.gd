extends Node2D

# preloads scenes
var TowerScene = preload("res://Scenes/tower.tscn")
var EnemyScene = preload("res://Scenes/enemy.tscn")

@onready var groundLayer: TileMapLayer = $Ground
@onready var pathLayer: TileMapLayer = $Path

@onready var enemyPath: Path2D = $Path2D

var occupied = {}

func _unhandled_input(event: InputEvent) -> void:
	# Unhandled is lower priority input hanlding runs this script everytime the player inputs the selected input
	
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			
			var world_position = event.position
			
			var cellClicked = groundLayer.local_to_map(world_position)
			# creates a new variable that finds where you are clicking from on the tileset
			
			var tileData = groundLayer.get_cell_tile_data(cellClicked)
			# creates a new variable that gets the cell info from where you click
			
			if tileData.get_custom_data("buildable"):
				
				if occupied.has(cellClicked):
					print("Tower here already")
					return
				
				var cellCentre = groundLayer.map_to_local(cellClicked)
				
				var tower = TowerScene.instantiate()
				tower.position = cellCentre
				add_child(tower)
				print("Tower built")
				
				occupied[cellClicked] = true
				
			else:
				print("can't build here")
func _on_enemy_spawner_timeout():
	var enemy = EnemyScene.instantiate()
	enemyPath.add_child(enemy)
	
	
	
