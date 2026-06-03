extends CanvasLayer

@onready var inventory = $Inventory
@onready var slots: Array = $Inventory/GridContainer.get_children()
@onready var equipment_slot_ui = $Inventory/GridContainer2.get_children()
@onready var buff_slot = $Inventory/ScrollContainer/VBoxContainer
@onready var buff_ui = preload("res://Components/Inventory/buff_ui_for_inven.tscn")
@onready var player_stat_ui = [
	$Inventory/TextureRect2/HBoxContainer/Label2,
	$Inventory/TextureRect2/HBoxContainer2/Label2,
	$Inventory/TextureRect2/HBoxContainer3/Label2,
	$Inventory/TextureRect2/HBoxContainer4/Label2,
	$Inventory/TextureRect2/HBoxContainer5/Label2,
	$Inventory/TextureRect2/HBoxContainer6/Label2,
	$Inventory/TextureRect2/HBoxContainer7/Label2,
	$Inventory/TextureRect2/HBoxContainer8/Label2
]
@onready var player = get_parent()
@onready var equipments_slot: Dictionary = {
	0: {
		"is_equip": false,
		"equipment": null
	},
	1: {
		"is_equip": false,
		"equipment":  null
	},
	2: {
		"is_equip": false,
		"equipment":  null
	},
	3: {
		"is_equip": false,
		"equipment":  null
	}
}
var is_open_inventory = false
var can_toggle_inventory = true
var inventory_manager

func _ready() -> void:
	inventory_manager = GameData.inventory_manager
	inventory_manager.update.connect(update_slots)
	for i in range(slots.size()):
		slots[i].index = i
	update_slots()
	update_equipment_slots()
	update_stat_ui()
	close()

func update_slots():
	for i in range(min(inventory_manager.slots.size(), slots.size())):
		slots[i].update(inventory_manager.slots[i])

func update_equipment_slots():
	for i in range(equipment_slot_ui.size()):
		equipment_slot_ui[i].update(equipments_slot[i]["equipment"])


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Inventory") and can_toggle_inventory and GameData.is_shoping == false:
		toggle_inventory()


func toggle_inventory():
	can_toggle_inventory = false
	if is_open_inventory:
		close()
	else:
		open()
	is_open_inventory = !is_open_inventory
	can_toggle_inventory = true

func open():
	update_stat_ui()
	update_buff_slot()
	inventory.visible = true
	$ColorRect.visible = true 
	get_parent().set_process(false)
	get_parent().set_physics_process(false)


func close():
	update_equipment_slots()
	update_stat_ui()
	inventory.visible = false
	$ColorRect.visible = false 
	get_parent().set_process(true)
	get_parent().set_physics_process(true)

func using_item(index: int):
	if inventory_manager.slots[index].item != null && inventory_manager.slots[index].amount > 0 :
		if inventory_manager.slots[index].item.has_method("using"):
			inventory_manager.slots[index].item.using(player)
			inventory_manager.slots[index].amount -= 1
			if inventory_manager.slots[index].amount == 0:
				inventory_manager.slots[index].item = null
			update_slots()
			return
		#print("pre equip equipments")
		if inventory_manager.slots[index].item is Equipment:
			var is_equipt = false
			if inventory_manager.slots[index].item is Weapons && equipments_slot[0]["is_equip"] == false:
				var temp = inventory_manager.slots[index].item as Weapons
				#print("pre equip equipments 1")
				if temp.has_method("equip"):
					#print("pre equip equipments 2")
					temp.equip(player, temp.type)
					equipments_slot[0]["is_equip"] = true
					equipments_slot[0]["equipment"] = temp
					is_equipt = true
			if inventory_manager.slots[index].item is Helmet && equipments_slot[1]["is_equip"] == false:
				var temp = inventory_manager.slots[index].item as Helmet
				if temp.has_method("equip"):
					temp.equip(player, temp.type)
					equipments_slot[1]["is_equip"] = true
					equipments_slot[1]["equipment"] = temp
					is_equipt = true
			if inventory_manager.slots[index].item is Armor && equipments_slot[2]["is_equip"] == false:
				var temp = inventory_manager.slots[index].item as Armor
				if temp.has_method("equip"):
					temp.equip(player, temp.type)
					equipments_slot[2]["is_equip"] = true
					equipments_slot[2]["equipment"] = temp
					is_equipt = true
			if inventory_manager.slots[index].item is Shoe && equipments_slot[3]["is_equip"] == false:
				var temp = inventory_manager.slots[index].item as Shoe
				if temp.has_method("equip"):
					temp.equip(player, temp.type)
					equipments_slot[3]["is_equip"] = true
					equipments_slot[3]["equipment"] = temp
					is_equipt = true
			if is_equipt == true:
				inventory_manager.slots[index].amount -= 1
				if inventory_manager.slots[index].amount == 0:
					inventory_manager.slots[index].item = null
		update_equipment_slots()
		update_stat_ui()
		update_slots()

func get_slot_item(index: int):
	if inventory_manager.slots[index].item != null && inventory_manager.slots[index] != null:
		return inventory_manager.slots[index].item


func swap_item(index: int, index2: int):
	if inventory_manager.slots[index].item != null:
		return
	var temp = Inventory_Slot.new()
	#temp
	temp.item = inventory_manager.slots[index].item
	temp.amount = inventory_manager.slots[index].amount
	#inventory_manager.slots[index] -> target2
	inventory_manager.slots[index].item = inventory_manager.slots[index2].item
	inventory_manager.slots[index].amount = inventory_manager.slots[index2].amount
	#temp -> inventory_manager.slots[index2]
	inventory_manager.slots[index2].item = temp.item
	inventory_manager.slots[index2].amount = temp.amount
	update_slots()
	print("swap success!")


func remove_equip(index):
	#print("remove item")
	#print( equipments_slot[index]["equipment"])
	var temp = equipments_slot[index]["equipment"] as Item
	#print("kt temp là : ", temp is Item)
	player.remove_equip(equipments_slot[index]["equipment"])
	inventory_manager.insert(temp)
	equipments_slot[index]["equipment"] = null
	equipments_slot[index]["is_equip"] = false
	update_slots()
	update_equipment_slots()
	update_stat_ui()
	
func update_stat_ui():
	for i in range(player_stat_ui.size()):
		match i:
			0:
				player_stat_ui[i].text = str(player.HP)
			1:
				player_stat_ui[i].text = str(player.ATK)
			2:
				player_stat_ui[i].text = str(player.MANA)
			3:
				player_stat_ui[i].text = str(player.SPD)
			4:
				player_stat_ui[i].text = str(player.HP_RECOVER)
			5:
				player_stat_ui[i].text = str(player.MANA_RECOVER)
			6:
				player_stat_ui[i].text = str(player.DEF)
			7:
				player_stat_ui[i].text = str(player.CRIT)

func update_buff_slot():
	for slot in buff_slot.get_children():
		slot.queue_free()
	#print("gamedata is null? ", GameData == null)
	var buffs = GameData.playerBuffs
	#print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>dixe",buffs.size())
	if buffs != null:
		for buff in buffs:
			if buff != null:
				var temp = buff_ui.instantiate()
				temp.buff = buff
				#print('>>>>>>>>>>>>>>>>>>>>test', buff.texture)
				temp.update_ui()
				buff_slot.add_child(temp)
	
