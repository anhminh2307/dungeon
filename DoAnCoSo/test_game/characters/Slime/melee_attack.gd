extends State 

@export var melee_dame = 30
var has_transitioned := false
var can_transition: bool = false


func enter():
	super.enter()
	animation_player.play("melee_attack")
	await animation_player.animation_finished
	can_transition = true

func take_damage():
	if player.has_method("take_damage"):
		var distance = owner.direction.length()
		if distance > 70:
			return
		AudioManager.play_sound("slime_slash")
		player.take_damage(melee_dame,self)

func transition():
	if can_transition:
		can_transition = false
		get_parent().change_state("Reset")
