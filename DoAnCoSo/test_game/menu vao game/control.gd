extends Control

@onready var slider = $VolumeSlider
var check = false
func _ready():
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), 30)
	slider.value = 30
	slider.connect("value_changed", Callable(self, "_on_volume_slider_changed"))
	$CheckBox.button_pressed = true

func _on_volume_slider_value_changed(value: float) -> void:
	var db = linear_to_db(value / 10)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), db)
	
	var config = ConfigFile.new()
	config.set_value("audio", "master_volume", value)
	config.save("user://settings.cfg")


func _on_check_box_toggled(toggled_on: bool) -> void:
	AudioManager.set_mute(not toggled_on)
