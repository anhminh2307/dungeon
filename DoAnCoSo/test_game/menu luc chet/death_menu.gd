extends Control


func _ready() -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_reset_pressed() -> void:
	GoldManager.reset()
	GameData.new_player()
	get_tree().change_scene_to_file("res://Map/house.tscn")
