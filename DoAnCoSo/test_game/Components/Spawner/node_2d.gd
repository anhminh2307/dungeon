extends Spawner
func _ready():
	randomize()
	$Area2D.disable_mode = true
	var door = get_node("../Doors/Door")
	if door.has_signal("start_round"):
		door.connect("start_round", Callable(self, "player_enter")) 
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		spawn_wave()


func player_enter():
	$Area2D.disable_mode = false
