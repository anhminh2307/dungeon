extends Node

@export var mute: bool = false

func set_mute(is_mute: bool):
	mute = is_mute

	for child in get_children():
		if child is AudioStreamPlayer:
			child.stream_paused = mute


func play_sound(sound: String):
	if mute:
		return  # Không phát nếu đang mute

	var audio = get_node_or_null(sound)
	if audio and audio is AudioStreamPlayer:
		audio.play()

func reset_background_sound():
	$sound_game.play(0.0)
