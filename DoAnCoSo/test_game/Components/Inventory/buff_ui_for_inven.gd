extends Control
@onready var buff_icon = $buff_icon
@export var buff : Buff
@onready var choose_buff_ui = get_parent().get_parent().get_parent()
@onready var BuffsManager = preload("res://Components/Buff_System/BuffManager.tres")
@onready var player = get_parent().get_parent().get_parent().get_parent()

func update_ui():
	if buff == null:
		return
	$buff_icon.texture = buff.texture
	$Label.text = "+"+str(buff.value)+" "+buff.name
