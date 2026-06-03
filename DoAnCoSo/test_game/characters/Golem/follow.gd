extends State

var has_transitioned := false

func enter():
	super.enter()
	owner.set_physics_process(true)
	animation_player.play("idle")
	has_transitioned = false

 
func exit():
	super.exit()
	owner.set_physics_process(false)
 
func transition():
	var distance = owner.direction.length()
	if distance < 50:
		get_parent().change_state("MeleeAttack")
	elif distance > 70:
		var chance = randi() % 3
		match chance:
			0:
				get_parent().change_state("HomingMissile")
			1:
				get_parent().change_state("LaserBeam")
			2:
				get_parent().change_state("Dash")
