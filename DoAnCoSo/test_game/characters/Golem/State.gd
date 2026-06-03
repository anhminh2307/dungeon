extends Node2D
class_name State

var player 
@onready var animation_player = owner.find_child("AnimationPlayer")
@onready var debug = owner.find_child("debug")

func _ready():
	if get_tree().current_scene.find_child("Player"):
		player = get_tree().current_scene.find_child("Player")
	else:
		player = GameData.player
	set_physics_process(false)

func enter():
	set_physics_process(true)

func exit():
	set_physics_process(false)

func transition():
	pass

func _physics_process(delta: float):
	transition()
	debug.text = name
