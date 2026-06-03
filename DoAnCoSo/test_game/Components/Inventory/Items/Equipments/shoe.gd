extends GearPiece
class_name Shoe

var type: String = "Shoe"
@export var sub_stat_type: Array[String] = ["SPD", "ATK"]

func setup() -> void:
	generation_equipment(type, sub_stat_type)
