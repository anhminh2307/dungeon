extends State

var can_transtate = false

func enter():
	super.enter()
	var cam = player.get_node("Camera2D")
	if cam:
		player.set_physics_process(false)
		player.set_process(false)
		SkillManager.is_bowing_arrow = true
		await smooth_camera_to(cam, global_position)
	animation_player.play("tranform")
	await animation_player.animation_finished
	$"../../Sprite2D3".visible = true
	$"../../Sprite2D".visible = false
	$"../..".add_to_group("boss")
	can_transtate = true
	
func transition():
	if can_transtate:
		var cam = player.get_node("Camera2D")
		if cam:
			SkillManager.is_bowing_arrow = false
			player.set_process(true)
			player.set_physics_process(true)
			cam.global_position = player.global_position
		get_parent().change_state("Reset")

func smooth_camera_to(cam: Camera2D, target_pos: Vector2) -> void:
	while cam.global_position.distance_to(target_pos) > 1:
		cam.global_position = cam.global_position.move_toward(target_pos, 120 * get_process_delta_time())
		await get_tree().process_frame
