extends Control

func _input(event):
	if event.is_action_pressed("pause"):
		active()


func active():
	get_tree().paused = not get_tree().paused
	$".".visible = get_tree().paused

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	active()


func _on_button_2_pressed() -> void:
	GoldManager.reset()
	GameData.new_player()
	AudioManager.reset_background_sound()
	active()
	get_tree().change_scene_to_file("res://Map/house.tscn")


func _on_button_3_pressed() -> void:
	get_tree().quit()
