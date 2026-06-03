extends CanvasLayer

@onready var BuffsManager = preload("res://Components/Buff_System/BuffManager.tres")
@onready var buffUIs = [
	$Control/NinePatchRect/BuffUI,
	$Control/NinePatchRect/BuffUI2,
	$Control/NinePatchRect/BuffUI3
]
var buffs : Array[Buff]

func _ready() -> void:
	open()

func open():
	$Control.visible = true
	$ColorRect.visible = true 
	Engine.time_scale = 0
	update()

func close():
	$Control.visible = false
	$ColorRect.visible = false 
	Engine.time_scale = 1

func update():
	#print("update")
	buffs = BuffsManager.get_3_buffs()
	for index in range(buffUIs.size()):
		buffUIs[index].buff = buffs[index]
		buffUIs[index].update_ui()




func _on_texture_rect_pressed() -> void:
	if GoldManager.total_gold >= 50:
		GoldManager.use_gold(50)
		update()
