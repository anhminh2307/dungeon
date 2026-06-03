extends Area2D
@onready var bliza = preload("res://Skill/blizzard_skill.gd") 
var speed_percent = 0.1
var duration = 5 
var dame = 30
var list_enemies: Array

var is_placed: bool = false:
	set(value):
		is_placed = value
		$CollisionShape2D.disabled = false
		$Timer.start()
		$Indicator.hide()
		$GPUParticles2D.emitting = true
		$GPUParticles2D2.emitting = true
 
func _physics_process(delta):
	if not is_placed:
		position = get_global_mouse_position()
 
func _input(event):
	if event.is_action_pressed("place"):
		is_placed = true
 
 
func _on_body_entered(body):
	if body.is_in_group("enemies"):
		body.speed -= 20
		if body.has_method("take_damage"):
			body.take_damage(dame)
			list_enemies.append(body)
	if body.is_in_group("boss"):
		if body.has_method("take_damage"):
			body.take_damage(dame)
			list_enemies.append(body)
 
 
func _on_timer_timeout():
	queue_free()


func _on_timer_2_timeout() -> void:
	for ene in list_enemies:
		if ene && ene.has_method("take_damage"):
			ene.take_damage(dame)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		body.speed += 20
		list_enemies.append(body)
	if body.is_in_group("boss"):
		list_enemies.append(body)
