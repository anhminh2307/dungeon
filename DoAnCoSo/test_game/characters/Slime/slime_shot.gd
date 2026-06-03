extends Area2D

var dame = 40
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionShape2D.disabled = true
	
func show_colli_and_dame():
	$CollisionShape2D.disabled = false
	$Timer.start()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if body.has_method("take_damage"):
			body.take_damage(dame)
			$CollisionShape2D.disabled = true

func end_collision():
	$CollisionShape2D.disabled = true

func sound():
	AudioManager.play_sound("dinh3")

func _on_timer_timeout() -> void:
	queue_free()
