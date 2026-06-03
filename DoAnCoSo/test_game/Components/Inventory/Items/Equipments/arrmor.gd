extends GearPiece
class_name Armor

var type: String = "Armor"
@export var sub_stat_type: Array[String] = ["DEF", "HP", "CRIT", "MANA"]

func setup() -> void:
	generation_equipment(type, sub_stat_type)
