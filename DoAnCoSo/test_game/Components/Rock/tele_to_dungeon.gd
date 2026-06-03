extends Sprite2D


func _remove_player_and_change_scene():
	get_tree().current_scene.remove_child(GameData.player)
	get_tree().change_scene_to_file("res://Map/boss_room.tscn")


func _on_area_2d_body_entered(body: Node2D) -> void:
	call_deferred("_remove_player_and_change_scene")
