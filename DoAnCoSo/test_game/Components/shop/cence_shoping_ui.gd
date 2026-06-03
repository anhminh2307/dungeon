extends CanvasLayer

@onready var inventory = $Control/inventory
@onready var slots: Array = $Control/inventory.get_children()
@onready var sell_slots = $Control/sell.get_children()
@onready var all_item_sell_ui = $Control/all_item/MarginContainer/VBoxContainer
@onready var sell_item_ui = preload("res://Components/shop/item_shop_ui.tscn")
@onready var all_item_sell
@onready var list_sell_slot: Array = []
@onready var item_manager = ItemsManager.new()
var items_shop_sell: Array[Item]
var inventory_manager

func _ready() -> void:
	inventory_manager = GameData.inventory_manager
	visible = false
	items_shop_sell = item_manager.get_all_item_can_use()
	for i in range(sell_slots.size()):
		list_sell_slot.append(Inventory_Slot.new())
		sell_slots[i].is_sell_slot = true
		sell_slots[i].index = i
	for i in range(slots.size()):
		slots[i].index = i
	
	update_list_sell_item()


func open():
	get_tree().create_timer(0.3).timeout
	visible = true
	update_slots()
	Engine.time_scale = 0


func close():
	visible = false
	return_item()
	Engine.time_scale = 1


func update_slots():
	for i in range(min(inventory_manager.slots.size(), slots.size())):
		slots[i].update(inventory_manager.slots[i])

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

func update_list_sell_item():
	#print("preupdate")
	for index in range(items_shop_sell.size()):
		#print(index,"index .....")
		var new_sell_item_ui = sell_item_ui.instantiate()
		new_sell_item_ui.update(items_shop_sell[index], index)
		all_item_sell_ui.add_child(new_sell_item_ui)
	all_item_sell = all_item_sell_ui.get_children()

func buy_item(index):
	var item = items_shop_sell[index] as ItemCanUse
	if GoldManager.total_gold < item.how_much:
		return
	inventory_manager.insert(item)
	GoldManager.use_gold(item.how_much)
	update_slots()
	#print("buy item succes, item index : ", index)


func _on_texture_button_pressed() -> void:
	GameData.is_shoping = false
	close()

##sell methor

func add_item_to_sell_slot(index):
	var item = inventory_manager.slots[index].item
	if item is Equipment:
		var empty_slot = list_sell_slot.filter(func(slot): return slot.item == null)
		if !empty_slot.is_empty():
			#print("insert success")
			empty_slot[0].item = item
			empty_slot[0].amount = 1
	else:
		var item_slots = list_sell_slot.filter(func(slot): return slot.item != null and slot.item.id == item.id)
		if !item_slots.is_empty():
			item_slots[0].amount += 1
		else:
			var empty_slot = list_sell_slot.filter(func(slot): return slot.item == null)
			if !empty_slot.is_empty():
				#print("insert success")
				empty_slot[0].item = item
				empty_slot[0].amount = 1
	inventory_manager.delete(item)
	update_slots()
	update_total_money()
	update_sell_slots()

func update_total_money():
	var total = 0
	for i in range(list_sell_slot.size()):
		if list_sell_slot[i].item != null:
			var temp = list_sell_slot[i].item
			total += temp.value * list_sell_slot[i].amount
	$Control/total_sell/Label.text = str(total)

func update_sell_slots():
	for i in range(sell_slots.size()):
		if i < list_sell_slot.size():
			sell_slots[i].update(list_sell_slot[i])
		else:
			sell_slots[i].clear() # Nếu slot logic không tồn tại, clear UI để tránh lỗi



func return_sell_item(index):
	var item = list_sell_slot[index].item
	if list_sell_slot[index].item == null:
		return
	inventory_manager.insert(item)
	list_sell_slot[index].amount -= 1
	if list_sell_slot[index].amount == 0:
		list_sell_slot[index].item = null
		list_sell_slot[index].amount = 0
	update_slots()
	update_sell_slots()
	update_total_money()

func _on_sell_btn_pressed() -> void:
	var value = int($Control/total_sell/Label.text)
	GoldManager.collect_gold(value)
	for slot in list_sell_slot:
		slot.item = null
		slot.amount = 0
	update_sell_slots()
	update_total_money()
	update_slots()

func return_item():
	for i in range(list_sell_slot.size()):
		if list_sell_slot[i].item != null:
			inventory_manager.get_alot_of_item(list_sell_slot[i].item, list_sell_slot[i].amount)
			list_sell_slot[i].item = null
			list_sell_slot[i].amount = 0
			#print("return item sell slot : ", i)
	update_sell_slots()
