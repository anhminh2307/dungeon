extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameData.player.global_position = Vector2(200, 100)
	get_tree().current_scene.add_child(GameData.player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
