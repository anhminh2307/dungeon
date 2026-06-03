extends State

var can_translate = false
var melee_cooldown = 2.0
var melee_timer = 0.0

func enter():
	super.enter()
	animation_player.play("idle")

func exit():
	super.exit()
	owner.set_physics_process(false)
 
func transition():
	var distance = owner.direction.length()
	# Giảm cooldown theo thời gian
	if melee_timer > 0:
		melee_timer -= get_process_delta_time()
	if distance < 50:
		if melee_timer <= 0:
			melee_timer = melee_cooldown
			get_parent().change_state("MeleeAttack")
	elif distance > 70:
		var chance = randi() % 2
		match chance:
			0:
				get_parent().change_state("Follow")
			1:
				get_parent().change_state("Spell")
