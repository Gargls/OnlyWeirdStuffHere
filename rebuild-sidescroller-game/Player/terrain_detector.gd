extends RayCast2D

var terrain_detector: RayCast2D = self
@export var debug_mode: bool = false

func get_cell_data():
	if terrain_detector.is_colliding():


		var tilemap := terrain_detector.get_collider()

		if not tilemap is TileMapLayer:
			if debug_mode:
				print("Collider is: ", terrain_detector.get_collider().name)
			return

		var world_pos: Vector2 = terrain_detector.get_collision_point()
		var local_pos: Vector2 = tilemap.to_local(world_pos)
		var cell: Vector2i = tilemap.local_to_map(local_pos)
		var tile_data :TileData = tilemap.get_cell_tile_data(cell)
		if tile_data:
			var cell_material:int = tile_data.get_custom_data("terrain_type")
			var cell_grappleable:bool = tile_data.get_custom_data("grappleable")
			if debug_mode:
				print(get_path(),"Cell Location: ", cell, " Material Type: ", cell_material, " Grappleable: ", cell_grappleable)


			return {
				"cell_location": cell,
				"material_type": cell_material,
				"grappleable": cell_grappleable,
			}
		elif debug_mode && !tile_data:
			print("No tile data found at cell: ", cell)
			return null
