extends Control

@onready var item_icon = $CenterContainer/Panel/item_icon
@onready var main_stat = $main_stat
@onready var sub_stat_1 = $HBoxContainer2
@onready var sub_stat_2 = $HBoxContainer3
@onready var inventory = $"../../.."
@onready var index: int = 3


func update(equipment: Equipment):
	if equipment == null:
		item_icon.visible = false
		main_stat.visible = false
		sub_stat_1.visible = false
		sub_stat_2.visible = false
		$remove.visible = false
		return
	else:
		#print(">>>>>>>>>>>>>>>>>> mian stat",equipment.rarity)
		item_icon.texture = equipment.texture
		item_icon.visible = true
		$main_stat/value.text = str(equipment.main_stat)
		main_stat.visible = true
		if equipment.type == "Epic":
			$HBoxContainer3/stat.text = equipment.sub_stat_type_2
			$HBoxContainer3/value.text = str(equipment.sub_stat_2)
			$HBoxContainer3.visible = true
		if equipment.type == "Rare" || equipment.type == "Epic":
			$HBoxContainer2/stat.text = equipment.sub_stat_type_1
			$HBoxContainer2/value.text = str(equipment.sub_stat_1)
			$HBoxContainer2.visible = true
		$main_stat/value.text = str(equipment.main_stat)
		$main_stat.visible = true
		$remove.visible = true

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.double_click:
			#print("double Click using item")
			if inventory.has_method("remove_weapon"):
				inventory.remove_weapon(index)


func _on_remove_pressed() -> void:
	if inventory.has_method("remove_equip"):
			inventory.remove_equip(index)
