extends Item
class_name Equipment

@export var main_stat: int
@export var sub_stat_1: int = 0
@export var sub_stat_2: int = 0
@export var sub_stat_type_1: String
@export var sub_stat_type_2: String
@export var how_much: int
@export_enum("Common", "Rare", "Epic") var rarity
