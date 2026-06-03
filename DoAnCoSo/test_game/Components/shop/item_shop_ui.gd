extends Control

@onready var index: int
@onready var shoping_ui = $"../../../../../"
func _ready() -> void:
	return

func update(item: Item, i: int):
	#print("item -: ", item.name)
	if !item:
		$Sprite2D.visible = false
		$howMuch.visible = false
		$name.visible = false
		$descript.visible = false
	else:
		item = item as ItemCanUse
		#print(item.texture)
		$Sprite2D.visible = true
		$Sprite2D.texture = item.texture
		$howMuch.visible = true
		$howMuch.text = str(item.how_much)
		$name.visible = true
		$name.text = item.name
		$descript.visible = true
		$descript.text = str(item.descrip)
		index = i
		if GoldManager.total_gold < item.how_much:
			$".".modulate = Color("ffffffa1")
		
func _gui_input(event):
	if event is InputEventMouseButton:
		if event.double_click:
			shoping_ui.buy_item(index)
