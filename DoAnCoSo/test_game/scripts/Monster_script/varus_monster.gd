extends Monster

@export var shot : PackedScene
	
func attack():
	if is_die:
		return
	attacking = true
	$AnimatedSprite2D.play("attack")
	await get_tree().create_timer(.4).timeout
	var monster_shot = shot.instantiate()
	monster_shot.dame = ATK
	monster_shot.play("begin")
	monster_shot.position = global_position
	monster_shot.direction = (player.global_position - global_position).normalized()
	get_tree().current_scene.call_deferred("add_child", monster_shot)
