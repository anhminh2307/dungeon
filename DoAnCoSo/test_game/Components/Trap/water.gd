extends Node2D

var target_spd 

func _on_area_2d_body_entered(body: Node2D) -> void:
	#print(">>>>>>>>>>>>>>>>>>>> enter")
	if body.is_in_group("Player"):
		target_spd = body.SPD
		body.SPD = 40


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.SPD = target_spd
