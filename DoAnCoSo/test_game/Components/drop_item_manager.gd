extends Resource
class_name DropTable
@export var drops_cant_use: Array[Item] = [
	preload("res://Components/Inventory/Items/Items_cant_use/goden_ball.tres"),
	preload("res://Components/Inventory/Items/Items_cant_use/monster_drop.tres")
]
@export var drops_usable: Array[Dictionary] = [
	{"item": preload("res://Components/Inventory/Items/Item_usables/small_potion.tres"), "change": 0.6},
	{"item": preload("res://Components/Inventory/Items/Item_usables/small_potion.tres"), "change": 0.2},
	{"item": preload("res://Components/Inventory/Items/Item_usables/small_mana.tres"), "change": 0.6},
	{"item": preload("res://Components/Inventory/Items/Item_usables/big_mana.tres"), "change": 0.2},
]

@export var weapons: Array[Dictionary] = [
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/cm_knife.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/cm_sword.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/r_hammer.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/r_sword.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/e_sword.tres"), "change": 0.1},
	{"item": preload("res://Components/Inventory/Items/Equipments/weapons/e_sword_2.tres"), "change": 0.1}
]

@export var helmets: Array[Dictionary] = [
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/cm_helmet.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/cm_iron_helmet.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/r_helmet.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/r_helmet_2.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/e_helmet.tres"), "change": 0.1},
	{"item": preload("res://Components/Inventory/Items/Equipments/helmet/e_helmet_2.tres"), "change": 0.1}
]

@export var Armors: Array[Dictionary] = [
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/cm_armor.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/cm_armor_2.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/r_armor.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/r_armor_2.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/e_armor.tres"), "change": 0.1},
	{"item": preload("res://Components/Inventory/Items/Equipments/armor/e_armor_2.tres"), "change": 0.1}
]

@export var shoes: Array[Dictionary] = [
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/cm_shoe.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/cm_shoe_2.tres"), "change": 0.8},
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/r_shoe.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/r_shoe_2.tres"), "change": 0.5},
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/e_shoe.tres"), "change": 0.1},
	{"item": preload("res://Components/Inventory/Items/Equipments/Shoe/e_shoe_2.tres"), "change": 0.1}
]

@export var drop_equipment: Array[Dictionary] = [
	{"id": 0,"equipment":weapons},
	{"id": 1,"equipment":helmets},
	{"id": 2,"equipment":Armors},
	{"id": 3,"equipment":shoes},
]

func random_drop_item(equipchange: float, item_cant_us_change:float, itemchange: float):
	var items: Array = []
	randomize()
	var rng = randf_range(1, 100)
	if rng <= equipchange:
		var rng_equip = randi() % 4
		var target: Array
		if drop_equipment[rng_equip] != null:
			target = drop_equipment[rng_equip]["equipment"]
		if  target.size() > 0:
			var equipments = target
			var rng_rank = randf_range(0.1,1.0 )
			print("equicment rate change : ", rng_rank)
			var equipment_can_drop : Array
			for item in equipments:
				if item["change"] >= rng_rank:
					equipment_can_drop.append(item)
			if equipment_can_drop.size() > 0:
				var rng_equic_2 = randi() % equipment_can_drop.size()
				items.append(equipment_can_drop[rng_equic_2]["item"])
	if rng <= itemchange:
		var rng_2 = randi() % drops_usable.size()
		if drops_usable[rng_2] != null:
			items.append(drops_usable[rng_2]["item"])
	if rng <= item_cant_us_change:
		var rng_3 = randi() % drops_cant_use.size()
		if drops_cant_use[rng_3] != null:
			items.append(drops_cant_use[rng_3])
	# re load type
	for i in items:
		if i.has_method("setup"):
			#print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> setup ")
			i.setup()
	return items
