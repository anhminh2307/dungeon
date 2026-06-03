extends Node2D

@onready var golem = preload("res://characters/Slime/slime.tscn")

func _ready() -> void:
	GameData.player.global_position = Vector2(200, 100)
	get_tree().current_scene.add_child(GameData.player)
	var boss = golem.instantiate()
	boss.player = GameData.player
	boss.global_position = Vector2(800, 76)
	get_tree().current_scene.add_child(boss)
	
