extends Spawner_Area

@onready var nextSize = $next_size
@onready var potal = preload("res://pixelArt/Portal/portal.tscn")

func spawn_wave():
	print("wave : ", wave)
	if wave == 4:
		emit_signal("end_round")
		is_active = false
		var gold_tres = golden_tres.instantiate()
		gold_tres.position = position + tres_point.position
		var Potal = potal.instantiate()
		Potal.position = position + nextSize.position
		get_tree().current_scene.add_child(gold_tres)
		get_tree().current_scene.add_child(Potal)
		queue_free()
	else:
		elite_on_screen = 0
		print("bắt đầu wave: ", wave)
		var enemy_count = 1 + wave * 2
		
		if wave == 3:
			spawn_elite()
		for j in range(enemy_count):
			spawn_enemy()
			await get_tree().create_timer(0.3).timeout
		wave += 1
