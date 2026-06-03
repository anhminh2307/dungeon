extends GearPiece
class_name Helmet

var type: String = "Helmet"
@export var sub_stat_type: Array[String] = ["DEF", "HP", "MANA"]

func setup() -> void:
	generation_equipment(type, sub_stat_type)
