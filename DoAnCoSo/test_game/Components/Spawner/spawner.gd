class_name Spawner extends Node2D

signal start_round
signal end_round

@export var enemys: Array[PackedScene]
@export var elite: PackedScene
@onready var wave = 1
@onready var collision_shape = $Area2D/CollisionShape2D
@onready var golde_tres = preload("res://Components/gold_tres.tscn")
var enemy_on_screen = 0
var elite_on_screen = 0
var wave_number = 3
var is_active = false

func _ready():
	var enter_area = collision_shape.shape
	if enter_area is CircleShape2D:
		var radius = enter_area.radius
		#print("Radius: ", radius)
	$Area2D.disable_mode = true
	randomize() 



func spawn_random_enemy():
	var scene = enemys[randi() % enemys.size()]
	var enemy = scene.instantiate()
	add_child(enemy)
	enemy.position = get_valid_spawn_in_area()
	enemy_on_screen += 1
	#print(enemy_on_screen)
	if enemy.has_signal("enemy_died"):
		enemy.connect("enemy_died", Callable(self, "_on_enemy_died"))


func spawn_elite():
	var elite_enemy = elite.instantiate()
	add_child(elite_enemy)
	elite_enemy.position = get_valid_spawn_in_area()
	elite_on_screen += 1
	enemy_on_screen += 1
	
	if elite_enemy.has_signal("enemy_died"):
		elite_enemy.connect("enemy_died", Callable(self, "_on_enemy_died"))


func spawn_wave():
	if wave == 4:
		emit_signal("end_round")
		is_active = false
		queue_free()
	elite_on_screen = 0
	print("bắt đầu wave: ",wave)
	var enemy_count = 1 + wave * 2
	
	if wave == 3:
		spawn_elite()

	for j in range(enemy_count):
		spawn_random_enemy()
		await get_tree().create_timer(0.3).timeout
	wave += 1



func _on_enemy_died():
	enemy_on_screen -= 1
	print("còn lại: ",enemy_on_screen)
	
	if enemy_on_screen <= 0:
		await get_tree().create_timer(1.0).timeout # nghỉ 1s giữa các wave
		spawn_wave()


func get_valid_spawn_in_area(attempts := 20) -> Vector2:
	var shape: Shape2D = collision_shape.shape
	var nav_map := get_world_2d().navigation_map

	for i in range(attempts):
		var offset := Vector2.ZERO

		if shape is CircleShape2D:
			var radius = (shape as CircleShape2D).radius
			offset = Vector2(randf_range(-radius, radius), randf_range(-radius, radius))
			if offset.length() > radius:
				continue
		elif shape is RectangleShape2D:
			var extents = (shape as RectangleShape2D).extents
			offset = Vector2(randf_range(-extents.x, extents.x), randf_range(-extents.y, extents.y))

		var spawn_pos := global_position + offset
		var closest_point = NavigationServer2D.map_get_closest_point(nav_map, spawn_pos)

		# Kiểm tra điểm này có gần NavMesh không
		if closest_point.distance_to(spawn_pos) < 5:
			return closest_point

	# Nếu sau nhiều lần thử mà không tìm được, trả về vị trí trung tâm
	print("⚠ Không tìm được vị trí spawn hợp lệ.")
	return NavigationServer2D.map_get_closest_point(nav_map, global_position)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if !is_active:
		is_active = true
		emit_signal("start_round")
		await get_tree().create_timer(0.8).timeout
		spawn_wave()
