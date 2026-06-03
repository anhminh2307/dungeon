extends Node2D

var is_rorate = false
func _physics_process(delta: float) -> void:
	$HBoxContainer.rotation +=  2.0 * delta
	$HBoxContainer/Sprite2D.rotation -=  9.0 * delta
	$HBoxContainer/Sprite2D2.rotation -=  9.0 * delta


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies") || body.is_in_group("boss"):
		if body.has_method("take_damage"):
			body.take_damage(10)
