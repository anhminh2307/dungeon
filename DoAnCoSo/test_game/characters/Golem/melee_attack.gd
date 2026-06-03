extends State 

@export var melee_dame = 10
var count = 0
var can_transition: bool = false
func enter():
	super.enter()
	count+=1
	if count == 40:
		can_transition = true
	animation_player.play("melee_attack")

func take_damage():
	if player.has_method("take_damage"):
		player.take_damage(melee_dame,self)
		can_transition = true

func transition():
	if owner.direction.length() > 40:
		get_parent().change_state("Follow")
	if can_transition:
		can_transition = false
		get_parent().change_state("Space")
		count = 0
