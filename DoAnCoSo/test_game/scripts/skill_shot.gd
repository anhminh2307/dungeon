extends Area2D
class_name Skill_Shot

var SPEED : float = 200
var direction : Vector2 = Vector2.RIGHT:
	set(value):
		direction = value
		#if ($AnimatedSprite2D.animation != "fire"):
		rotation = direction.angle()

var stopped := false
var dame := 0
var number_to_penetration := 0
var counter_pene :=0

func _physics_process(delta):
	if !stopped:
		position += SPEED * direction * delta

func play(animation_name = "fire"):
	$AnimatedSprite2D.play(animation_name)

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	handle_player_shot_hit(body)
			
func handle_player_shot_hit(body):
	if body.is_in_group("enemies") && !body.is_die:
		if body.has_method("take_damage"):
			body.take_damage(dame)
			counter_pene+=1
			if counter_pene >= number_to_penetration:
				stopped = true
				#print("testing")
				$AnimatedSprite2D.play("fire_end")
				await get_tree().create_timer(.2).timeout
				call_deferred("queue_free")
	if body.is_in_group("boss"):
		if body.has_method("take_damage"):
			body.take_damage(dame)
			counter_pene+=1
			if counter_pene >= number_to_penetration:
				stopped = true
				#print("testing")
				$AnimatedSprite2D.play("fire_end")
				await get_tree().create_timer(.2).timeout
				call_deferred("queue_free")
