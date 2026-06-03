extends Node2D
@export var item: Item
func _ready() -> void:
	$Sprite2D.texture = item.texture
	if item is Weapons || item is Helmet || item is Armor || item is Shoe:
		item = item.duplicate()
		item.setup()
	var offset = Vector2(randf_range(-16, 16), randf_range(16, -16))
	var final_position = global_position + offset
	var tween = create_tween()
	tween.tween_property(self, "global_position", final_position, 0.4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", final_position + Vector2(0, 16), 0.3).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_IN)
		

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if body.has_method("collect"):
			body.collect(item)
			queue_free()
