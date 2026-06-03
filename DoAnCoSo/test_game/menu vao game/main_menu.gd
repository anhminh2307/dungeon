extends Control


func _ready() -> void:
	var config = ConfigFile.new()
	if config.load("user://settings.cfg") == OK:
		var saved_volume = config.get_value("audio", "master_volume", 100.0)
		$Control/VolumeSlider.value = saved_volume
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(saved_volume / 100.0))

func change_scence():
	$Button.visible = false
	$Button2.visible = false
	$Button3.visible = false
	$Label.visible = false

func chang_sence_file():
	get_tree().change_scene_to_file("res://Map/house.tscn")


func _on_start_pressed() -> void:
	$CanvasLayer/AnimationPlayer.play("change_scence")


func _on_option_pressed() -> void:
	if $Control.visible == true:
		$Control.visible = false
		$Button.visible = true
		$Button3.visible = true
	else:
		$Control.visible = true
		$Button.visible = false
		$Button3.visible = false


func _on_exit_pressed() -> void:
	get_tree().quit()
