extends "res://scripts/gold_manager.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RichTextLabel.text = str(GoldManager.total_gold)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$RichTextLabel.text = str(GoldManager.total_gold)
