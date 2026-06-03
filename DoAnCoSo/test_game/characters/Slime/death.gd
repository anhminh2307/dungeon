extends State

func enter():
	super.enter()
	animation_player.play("death")
	await animation_player.animation_finished
	$"../..".queue_free()
	get_tree().change_scene_to_file("res://menu luc chet/win_menu.tscn")
