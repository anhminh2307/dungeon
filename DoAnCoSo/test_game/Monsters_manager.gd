extends Resource
class_name MonsterManager
@export var normal_monster: Array[PackedScene] = [
	preload("res://characters/anhMinh.tscn"),
	preload("res://characters/Creeper.tscn"),
	preload("res://characters/Skeleton.tscn"),
	preload("res://characters/Skeleton_2.tscn"),
	preload("res://characters/skull.tscn"),
	preload("res://characters/BotWheel/BotWheel.tscn"),
	preload("res://characters/Skeleton_3.tscn")
]
@export var high_monster: Array = [
	preload("res://characters/Necromancer.tscn"),
	preload("res://characters/Varus.tscn")
]

func get_random_1_normal_monster():
	var rng = randi() % normal_monster.size()
	return normal_monster[rng]

func get_random_1_high_monster():
	var rng = randi() % high_monster.size()
	return high_monster[rng]
