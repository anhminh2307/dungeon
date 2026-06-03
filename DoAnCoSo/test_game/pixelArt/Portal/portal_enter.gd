extends AnimatedSprite2D

@onready var map_boss = preload("res://Map/boss_room.tscn")

func _ready() -> void:
	$ColorRect.visible = false

func _on_body_entered(body: Node2D):
	call_deferred("_remove_player_and_change_scene")

func _remove_player_and_change_scene():
	get_tree().current_scene.remove_child(GameData.player)
	get_tree().change_scene_to_file("res://Map/boss_room.tscn")
