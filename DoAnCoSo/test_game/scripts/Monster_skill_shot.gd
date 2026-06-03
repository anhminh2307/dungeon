extends Skill_Shot

func _ready() -> void:
	SPEED = 150

func handle_player_shot_hit(body):
	if body.is_in_group("Player"):
		if body.has_method("take_damage"):
			stopped = true
			body.take_damage(dame)
			$AnimatedSprite2D.play("fire_end")
			await get_tree().create_timer(.2).timeout
			call_deferred("queue_free")
		
