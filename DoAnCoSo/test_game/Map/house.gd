extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameData.player.global_position = Vector2(525, 299)
	get_tree().current_scene.add_child(GameData.player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	call_deferred("_remove_player_and_change_scene")

func _remove_player_and_change_scene():
	get_tree().current_scene.remove_child(GameData.player)
	get_tree().change_scene_to_file("res://Map/overworld.tscn")
