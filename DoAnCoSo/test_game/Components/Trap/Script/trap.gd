extends Node2D

@export var damage: int = 10

@onready var area = $Area2D
@onready var anim = $AnimatedSprite2D

var is_active = false

func _ready() -> void:
	area.monitoring = false
	_start_trap_cycle()

func _start_trap_cycle() -> void:
	# Bắt đầu vòng lặp bất đồng bộ
	_run_trap_cycle()

func _run_trap_cycle() -> void:
	# Chạy bất đồng bộ để lặp lại
	while true:
		# 1. Phát hoạt ảnh begin
		anim.play("begin")
		is_active = true
		area.monitoring = true
		
		# 3. 1 giây hoạt động
		await get_tree().create_timer(1.0).timeout
		area.monitoring = false
		is_active = false
		
		# 4. Phát hoạt ảnh end
		anim.play("end")
		await get_tree().create_timer(2.0).timeout

func _on_area_2d_body_entered(body: Node2D) -> void:
	if is_active and body.is_in_group("Player"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
