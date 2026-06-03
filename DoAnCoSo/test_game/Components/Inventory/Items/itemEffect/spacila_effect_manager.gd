extends Resource
class_name SpecialEffectPool
@export var weapons_eff: Array[SpecialEffect] = [
	preload("res://Components/Inventory/Items/itemEffect/weapons_effect/atk_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/weapons_effect/crit_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/weapons_effect/lifesteal.tres"),
	preload("res://Components/Inventory/Items/itemEffect/weapons_effect/magic_ball.tres"),
	preload("res://Components/Inventory/Items/itemEffect/weapons_effect/skill_scale.tres")
]
@export var helmet_eff: Array[SpecialEffect] = [
	preload("res://Components/Inventory/Items/itemEffect/helmet/def_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/helmet/Hp_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/helmet/mana_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/helmet/thorn.tres")
]
@export var armor_eff: Array[SpecialEffect] = [
	preload("res://Components/Inventory/Items/itemEffect/armor/gold_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/armor/Hp_buff_armor.tres"),
	preload("res://Components/Inventory/Items/itemEffect/armor/nonEff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/armor/recover_hp.tres")
]
@export var shoe_eff: Array[SpecialEffect] = [
	preload("res://Components/Inventory/Items/itemEffect/shoe/dash_buff.tres"),
	preload("res://Components/Inventory/Items/itemEffect/shoe/spd_buff.tres")
]

func get_random_effect(type: String, item_type: String) -> SpecialEffect:
	var effects = get_array_buff(item_type)
	if effects.is_empty():
		#print("không tìm được hiệu ứng cho loại vật phẩm: ", item_type)
		return null
	match type:
		"Rare":
			var rate_change = randi() % 10
			if (rate_change <= 3):
				return
			return effects[randi() % effects.size()]
		"Epic":
			var rate_change = randi() % 10
			if (rate_change <= -1):
				return
			return effects[randi() % effects.size()]
		"Common":
			var rate_change = randi() % 10
			if (rate_change <= 10):
				return
			return effects[randi() % effects.size()]
		_:
			print("Unknown effect type: ", type)
			return null


func get_array_buff(type: String) -> Array[SpecialEffect]:
	match type:
		"Weapon":
			return weapons_eff
		"Helmet":
			return helmet_eff
		"Armor":
			return armor_eff
		"Shoe":
			return shoe_eff
		_:
			print("Unknown item type: ", type)
			return []
