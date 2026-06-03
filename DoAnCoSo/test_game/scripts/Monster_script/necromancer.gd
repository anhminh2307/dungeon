extends Monster
class_name Necromancer

@export var summon_count := 3  # Số lượng quái tối đa có thể triệu hồi
@export var summon_scene := preload("res://characters/Skeleton.tscn")  # Scene của quái được triệu hồi

var summoned_count = 0  # Đếm số quái đã triệu hồi
var summoned := false
func _ready():
	super._ready()

func attack():
	if is_die or summoned or summoned_count >= summon_count:
		return  # Nếu đã triệu hồi đủ quái hoặc đang triệu hồi, không làm gì thêm
	
	attacking = true
	summon_minions()

func summon_minions():
	summoned = true
	sprite.play("attack")  # Animation triệu hồi quái
	await  get_tree().create_timer(1.0).timeout
	# Triệu hồi quái
	for i in range(summon_count - summoned_count):  # Triệu hồi thêm cho đến khi đạt limit
		var summon = summon_scene.instantiate()
		get_parent().add_child(summon)
		summon.global_position = get_valid_nav_spawn_position()
		
		summon.connect("monster_died", Callable(self, "on_summoned_monster_die"))
		summoned_count += 1  # Tăng số lượng quái đã triệu hồi

	await get_tree().create_timer(5.0).timeout  # CD
	summoned = false
	attacking = false
	update_animation()

func get_valid_nav_spawn_position(attempts := 10) -> Vector2:
	var nav = get_world_2d().navigation_map
	for i in range(attempts):
		var offset = Vector2(randf_range(-40, 40), randf_range(-40, 40))
		var test_pos = global_position + offset
		if NavigationServer2D.map_get_closest_point(nav, test_pos).distance_to(test_pos) < 5:
			return test_pos
	return global_position

# Hàm để giảm số lượng quái đã triệu hồi khi quái bị tiêu diệt
func on_summoned_monster_die():
	summoned_count -= 1
