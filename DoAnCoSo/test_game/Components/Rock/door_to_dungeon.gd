extends Node2D
var spawner_list
func _ready():
	spawner_list = get_tree().get_nodes_in_group("spawner")
	open_door()

func _physics_process(delta):
	if spawner_list.size() > 0:
		var spawner = spawner_list[0]
		if spawner != null:
			if spawner.has_signal("start_round"):
				if not spawner.is_connected("start_round", Callable(self, "close_door")):
					spawner.connect("start_round", Callable(self, "close_door"))
			if spawner.has_signal("end_round"):
				if not spawner.is_connected("end_round", Callable(self, "open_door")):
					spawner.connect("end_round", Callable(self, "open_door"))
		else:
			spawner_list.remove_at(0)


func open_door():
	$door_open.visible = true
	$door_closed.visible = false

func close_door():
	$door_open.visible = false
	$door_closed.visible = true
