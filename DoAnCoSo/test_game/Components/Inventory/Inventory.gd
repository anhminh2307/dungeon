extends Resource
class_name Inventory

signal  update

@export var slots: Array[Inventory_Slot]

func insert(item: Item):
	if item is Equipment:
		#print("Lam duoc trang bi")
		var empty_slot = slots.filter(func(slot): return slot.item == null)
		if !empty_slot.is_empty():
			print("insert success")
			empty_slot[0].item = item
			empty_slot[0].amount = 1
			update.emit()
		return
	var item_slots = slots.filter(func(slot): return slot.item != null and slot.item.id == item.id)
	if !item_slots.is_empty():
		item_slots[0].amount += 1
	else:
		var empty_slot = slots.filter(func(slot): return slot.item == null)
		if !empty_slot.is_empty():
			empty_slot[0].item = item
			empty_slot[0].amount = 1
	print("insert success")
	update.emit()

func delete(item: Item):
	var item_slots = slots.filter(func(slot): return slot.item != null and slot.item.id == item.id)
	if !item_slots.is_empty():
		item_slots[0].amount -= 1
		if item_slots[0].amount == 0:
			item_slots[0].amount = 0
			item_slots[0].item = null
	update.emit()
	
func get_alot_of_item(item: Item, amount: int):
	if item is Equipment:
		var empty_slot = slots.filter(func(slot): return slot.item == null)
		if !empty_slot.is_empty():
			print("insert success")
			empty_slot[0].item = item
			empty_slot[0].amount = amount
		update.emit()
		return
	var item_slots = slots.filter(func(slot): return slot.item != null and slot.item.id == item.id)
	if !item_slots.is_empty():
		item_slots[0].amount += amount
	else:
		var empty_slot = slots.filter(func(slot): return slot.item == null)
		if !empty_slot.is_empty():
			print("insert success")
			empty_slot[0].item = item
			empty_slot[0].amount = amount
	update.emit()

func clear():
	for islot in slots:
		islot.reset()
