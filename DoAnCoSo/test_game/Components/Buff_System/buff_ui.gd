extends Control
@onready var buff_icon = $buff_icon
@export var buff : Buff
@onready var choose_buff_ui = get_parent().get_parent().get_parent()
@onready var BuffsManager = preload("res://Components/Buff_System/BuffManager.tres")
@onready var player = get_parent().get_parent().get_parent().get_parent()

func _gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		#print("Control clicked!")
		if choose_buff_ui:
			BuffsManager.active_buff(buff, player)
			choose_buff_ui.close()

func update_ui():
	if buff == null:
		return
	$buff_icon.texture = buff.texture
	$Label.text = "+"+str(buff.value)+" "+buff.name
	

func _on_mouse_entered() -> void:
	modulate = Color("ffffff")
	#print(choose_buff_ui)
	

func _on_mouse_exited() -> void:
	modulate = Color("ffffffa6")
