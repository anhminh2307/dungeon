extends Node2D
@onready var health_bar = $healProgess

var max_health := 100
var current_health := 100

# Called when the node enters the scene tree for the first time.
func _ready():
	update_health_bar()


func set_max_health(value: int):
	max_health = value
	current_health = value # cũng có thể reset máu đầy
	update_health_bar()

func set_current_health(value: int):
	current_health = clamp(value, 0, max_health)
	update_health_bar()
	
func get_hit_update_health(dame: int):
	current_health -= dame
	update_health_bar()

func get_curent_heal():
	return current_health

func update_health_bar():
	health_bar.max_value = max_health
	health_bar.value = current_health
