extends Control

@onready var item_icon = $CenterContainer/Panel/item_icon
@onready var amount = $Label
@onready var detail_ui = $Panel
@onready var inventory = $"../../.."
@onready var index: int

func _ready() -> void:
	detail_ui.visible = false
	$Panel2.visible = false


func update(slot : Inventory_Slot):
	if !slot.item:
		item_icon.visible = false
		amount.visible = false
		detail_ui.visible = false
	else:
		item_icon.texture = slot.item.texture
		amount.text = str(slot.amount)
		item_icon.visible = true
		amount.visible = true

func used_item():
	item_icon.visible = false
	amount.visible = false

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.double_click:
			#print("double Click using item")
			if inventory.has_method("using_item"):
				inventory.using_item(index)
				$Panel2.visible = false
			


func _on_mouse_entered() -> void:
	var slot_a = inventory.get_slot_item(index)
	if slot_a == null:
		return
	elif slot_a is Equipment:
		var temp = slot_a as GearPiece
		$Panel2/Label.text = temp.name
		if temp is Weapons:
			$Panel2/HBoxContainer/Label.text = "ATK"
		elif temp is Helmet:
			$Panel2/HBoxContainer/Label.text = "DEF"
		elif temp is Armor:
			$Panel2/HBoxContainer/Label.text = "HP"
		else: $Panel2/HBoxContainer/Label.text = "SPD"
		$Panel2/HBoxContainer/Label2.text = str(temp.main_stat)
		if temp.sub_stat_1 > 0:
			$Panel2/HBoxContainer2/Label.text = str(temp.sub_stat_type_1)
			$Panel2/HBoxContainer2/Label2.text =str(temp.sub_stat_1)
		else:
			$Panel2/HBoxContainer2/Label.visible = false
			$Panel2/HBoxContainer2/Label2.visible = false
		if temp.sub_stat_2 > 0:
			$Panel2/HBoxContainer3/Label.text = str(temp.sub_stat_type_2)
			$Panel2/HBoxContainer3/Label2.text =str(temp.sub_stat_2)
		else:
			$Panel2/HBoxContainer3/Label.visible = false
			$Panel2/HBoxContainer3/Label2.visible = false
		if temp.special_eff != null:
			$Panel2/RichTextLabel.text = temp.special_eff.name +" "+ temp.special_eff.discript+ " " + str(temp.special_eff.power)
		$Panel2.visible = true
	else:
		$Panel/Label.text = slot_a.name
		$Panel/RichTextLabel.text = slot_a.descrip
		detail_ui.visible = true
	return


func _on_mouse_exited() -> void:
	var slot_a = inventory.get_slot_item(index)
	if slot_a == null:
		return
	elif slot_a is Equipment:
		$Panel2.visible = false
	else:
		detail_ui.visible = false
	return

func _get_drag_data(_position):
	if inventory.get_slot_item(index) == null:
		return null
	var preview = TextureRect.new()
	preview.texture = item_icon.texture
	preview.expand = true
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	preview.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	preview.custom_minimum_size = Vector2(48, 48)  # Kích thước preview tùy chỉnh
	set_drag_preview(preview)
	return self  # Trả về chính item này để swap

func _can_drop_data(_pos, data):
	return data is Control and data != self


func _drop_data(_pos, data):
	if data is Control and data != self:
		var other_index = data.index
		#print("pre swap")
		inventory.swap_item(index, other_index)
