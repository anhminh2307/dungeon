extends Node2D

@onready var first_map = preload("res://world.tscn")
@onready var map_room = preload("res://Map/boss_room.tscn")
@onready var Player = preload("res://characters/Player.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var map = first_map.instantiate()
	get_tree().current_scene.add_child(map)
	$Player.global_position = Vector2(100, 100)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
