extends Equipment
class_name GearPiece

@export var random_main_stat: Vector2 = Vector2(10, 30)
@export var random_sub_stat: Vector2 = Vector2(5, 10)
@export var special_eff:SpecialEffect
# Reference đến file pool chứa hiệu ứng
@export var effect_pool: Resource = preload("res://Components/Inventory/Items/itemEffect/special_effect_manager.tres")

func equip(target, type: String):
	if target.is_in_group("Player"):
		if target.has_method("equip_item"):
			target.equip_item(self)

func remove(target):
	pass


func generation_equipment(type: String, sub_stat_type: Array[String] = ["DEF", "HP", "SPD", "ATK"]):
	
	main_stat = randi_range(random_main_stat.x, random_main_stat.y)
	#print(">>>>>>>>>>>>>> name ",name,">>>>>>>>>>>> type", rarity)
	match rarity:
		1:
			sub_stat_1 = randi_range(random_sub_stat.x, random_sub_stat.y)
			sub_stat_type_1 = sub_stat_type[randi() % sub_stat_type.size()]
			special_eff = effect_pool.get_random_effect("Rare", type)
		2:
			sub_stat_1 = randi_range(random_sub_stat.x, random_sub_stat.y)
			sub_stat_type_1 = sub_stat_type[randi() % sub_stat_type.size()]
			sub_stat_2 = randi_range(random_sub_stat.x, random_sub_stat.y)
			sub_stat_type_2 = sub_stat_type[randi() % sub_stat_type.size()]
			special_eff = effect_pool.get_random_effect("Epic", type)
		0:
			special_eff = effect_pool.get_random_effect("Common", type)
		_:
			print("Unknown rarity value: ", rarity)
