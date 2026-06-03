extends Node

var total_gold:int = 100
var is_buffer = false

func collect_gold (amouse:float):
	if is_buffer:
		var rng = randi_range(1, 10)
		if rng <= 2:
			total_gold += (amouse + amouse * 0.2) 
		else:
			total_gold += amouse
	else:
		total_gold += amouse

func reset():
	total_gold= 100
	is_buffer = false

func use_gold (value: int):
	if total_gold - value < 0:
		return
	total_gold -= value
