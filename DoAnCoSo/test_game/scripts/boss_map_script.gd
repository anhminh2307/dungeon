extends Area2D

@onready var door_ui = preload("res://Components/Door/door_temp.tscn")

func _on_body_exited(body: Node2D) -> void:
	call_deferred("_disable_collision")
	queue_free()

func _disable_collision():
	var door = door_ui.instantiate()
	door.global_position = Vector2(517, 165)
	get_tree().current_scene.add_child(door)
