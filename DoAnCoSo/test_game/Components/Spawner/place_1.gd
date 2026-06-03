extends Area2D
class_name Spawner_Area
signal start_round
signal end_round

@onready var wave = 1
@onready var collision_shape = $CollisionPolygon2D
@onready var monster_manager = MonsterManager.new()
@onready var golden_tres = preload("res://Components/gold_tres.tscn")

@onready var spawn_point = $spawn_point.polygon
@onready var tres_point = $spawn_tress
	

var enemy_on_screen = 0
var elite_on_screen = 0
var wave_number = 3
var is_active = false

func spawn_enemy():
	var scene = monster_manager.get_random_1_normal_monster()
	var enemy = scene.instantiate()
	enemy.global_position = position + get_random_point_in_polygon()
	get_tree().current_scene.add_child(enemy)
	enemy_on_screen += 1
	print(enemy_on_screen)
	if enemy.has_signal("enemy_died"):
		enemy.connect("enemy_died", Callable(self, "_on_enemy_died"))

func spawn_elite():
	var elite_enemy = monster_manager.get_random_1_high_monster().instantiate()
	elite_enemy.global_position = position + get_random_point_in_polygon()
	elite_on_screen += 1
	enemy_on_screen += 1
	if elite_enemy.has_signal("enemy_died"):
		elite_enemy.connect("enemy_died", Callable(self, "_on_enemy_died"))
		get_tree().current_scene.add_child(elite_enemy)

func get_random_point_in_polygon() -> Vector2:
	return spawn_point[randi() % spawn_point.size()]

func spawn_wave():
	print("wave : ", wave)
	if wave == 4:
		emit_signal("end_round")
		print(">>>>>>>>>>>>>>>>>>>>>>>>> cud", enemy_on_screen)
		is_active = false
		var gold_tres = golden_tres.instantiate()
		gold_tres.position = position + tres_point.position
		get_tree().current_scene.add_child(gold_tres)
		queue_free()
	else:
		elite_on_screen = 0
		print("bắt đầu wave: ", wave)
		var enemy_count = 1 + wave * 2
	
		if wave == 3:
			spawn_elite()
		for j in range(enemy_count):
			spawn_enemy()
			await get_tree().create_timer(0.3).timeout
		wave += 1

func _on_enemy_died():
	enemy_on_screen -= 1
	print("còn lại: ", enemy_on_screen)
	if enemy_on_screen <= 0:
		await get_tree().create_timer(0.4).timeout # nghỉ 1s giữa các wave
		spawn_wave()


func _on_body_entered(body: Node2D) -> void:
	if !is_active:
		is_active = true
		emit_signal("start_round")
		await get_tree().create_timer(1.0).timeout
		spawn_wave()
