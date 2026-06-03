extends Node

var is_casting_skill = false
var is_bowing_arrow = false
var in_range_teleport = true
func is_skill_cast():
	return is_casting_skill

func set_cast_skill(yn: bool = false):
	is_casting_skill = yn
	#print("set cast skill : " + str(yn))
	#print_stack()
