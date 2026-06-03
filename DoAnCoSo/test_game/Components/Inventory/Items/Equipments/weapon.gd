extends GearPiece
class_name Weapons

var type: String = "Weapon"
var sub_stat_type: Array[String] = ["ATK", "HP", "CRIT"]

func setup() -> void:
	generation_equipment(type, sub_stat_type)
	#print(">>>> name: ", name)
	#print(">>>> main stat : ", main_stat)
	#print(">>>> substat: ", sub_stat_type_1, sub_stat_1)
	#print(">>>> substat: ", sub_stat_type_2, sub_stat_2)
