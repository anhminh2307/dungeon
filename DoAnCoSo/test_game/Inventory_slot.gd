extends Resource
class_name Inventory_Slot

@export var item: Item = null
@export var amount: int = 0

func duplicate_slot() -> Inventory_Slot:
	var new_slot = Inventory_Slot.new()
	new_slot.item = item
	new_slot.amount = amount
	return new_slot

func reset():
	item = null
	amount = 0
