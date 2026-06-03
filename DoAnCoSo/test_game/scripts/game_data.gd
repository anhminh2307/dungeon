extends Node

var player_hp_bar : Node = null
var is_shoping = false
var is_active_tele = true
var playerBuffs : Array[Buff] = []
var player = preload("res://characters/Player.tscn").instantiate()
var equipment_slots
var is_cast_skill_teleport = false
var inventory_manager = preload("res://Components/Inventory/inventory_manager.tres")

func new_player ():
	playerBuffs = []
	if inventory_manager:
		inventory_manager.clear()
	var temp = preload("res://characters/Player.tscn")
	player = temp.instantiate()
