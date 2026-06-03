extends Control
@onready var item_icon = $CenterContainer/Panel/item_icon
@onready var amount = $amount
@onready var detail_ui = $Panel
@onready var parent = $"../../.."
var index
var is_sell_slot = false

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.double_click:
			#print("double Click to trading item")
			#print("is_sell_slot : ", is_sell_slot)
			if parent.has_method("add_item_to_sell_slot") && !is_sell_slot:
				parent.add_item_to_sell_slot(index)
			if parent.has_method("return_sell_item") && is_sell_slot:
				parent.return_sell_item(index)

#
func update(slot : Inventory_Slot):
	if !slot.item:
		item_icon.visible = false
		amount.visible = false
	else:
		item_icon.texture = slot.item.texture
		amount.text = str(slot.amount)
		item_icon.visible = true
		amount.visible = true
