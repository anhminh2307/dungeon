extends Monster

func die ():
	var rng = RandomNumberGenerator.new()
	var random_int = rng.randi_range(1, 2)
	is_die = true
	if random_int == 1:
		sprite.play("die")
	else:
		sprite.play("die_2")
	$".".remove_child(hpbar)
	$".".remove_child($CollisionShape2D)
	$".".remove_child($hitBox)
	$".".remove_child($NavigationAgent2D)
	#print("acs")
	#$".".player = 10
	if gold_path:
		var gold = gold_path.instantiate()
		gold.global_position = position  # Đặt vàng ở vị trí quái
		get_tree().current_scene.add_child(gold)  # Thêm vàng vào parent (scene không bị xoá)
		var item = DropTable.new().random_drop_item(10,60,70)
		if item == null:
			return
		for i in range(item.size()):
			var temp = note_item.instantiate()
			var item_temp = item[i].duplicate() 
			if item_temp.has_method("setup"):
				item_temp.setup()
			temp.item = item_temp
			temp.global_position = global_position
			get_tree().current_scene.add_child(temp)
	await get_tree().create_timer(2.0).timeout
	emit_signal("enemy_died")
	call_deferred("queue_free")
