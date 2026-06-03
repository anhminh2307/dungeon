extends Sprite2D


var can_be_placed:bool=true:
	set(value):
		can_be_placed = value
		if value:
			self_modulate = Color(1, 1, 1, 0.7)
		else:
			self_modulate = Color(1, 1, 1, 0.2)


func update_tile():
	var tile_map = get_tree().current_scene.find_child("TileMap")
	var tile_pos = tile_map.local_to_map(global_position)
	var tile_data: TileData = tile_map.get_cell_tile_data(0, tile_pos)

	if tile_data:
		var is_placeable = tile_data.get_custom_data("placeable")
		can_be_placed = is_placeable
	else:
		can_be_placed = false

func _physics_process(delta: float) -> void:
	if GameData.is_cast_skill_teleport:
		var player = get_parent()
		var origin = player.global_position
		var mouse_pos = get_global_mouse_position()
		var max_distance = 150.0 

		var direction = mouse_pos - origin
		var distance = direction.length()
	
		if distance > max_distance:
			direction = direction.normalized() * max_distance
		global_position = origin + direction
		update_tile()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("teleport") and can_be_placed and GameData.is_active_tele:
		var player = get_parent()
		player.position = global_position
		visible = false 
		GameData.is_active_tele = false 
		SkillManager.is_casting_skill = false
