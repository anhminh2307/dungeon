extends State

var is_spelling = false
var can_transition = false
var time_to_cast = 11
var time_to_spawn_skill_limit = 10
@export var spell = preload("res://characters/Slime/slime_shot.tscn")

func _physics_process(delta: float) -> void:
	if is_spelling && time_to_cast >= time_to_spawn_skill_limit:
		var slime_shot = spell.instantiate()
		if player:
			slime_shot.global_position = player.global_position
			get_tree().current_scene.add_child(slime_shot)
		time_to_cast = 0
	else: time_to_cast += delta * 5

func enter():
	super.enter()
	owner.set_physics_process(true)
	animation_player.play("spell")
	is_spelling = true
	$Timer.start()

func transition():
	print("can_trasition : ", can_transition)
	if can_transition:
		can_transition = false
		get_parent().change_state("Reset")

func _on_timer_timeout() -> void:
	can_transition = true
	transition()
