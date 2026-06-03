extends State
 
var can_transition: bool = false
 
func enter():
	super.enter()
	animation_player.play("follow")
	await dash()
	can_transition = true
 
func dash():
	var tween = create_tween()
	tween.tween_property(owner, "position", player.global_position, 0.9)
	await tween.finished
 
func transition():
	
	if can_transition:
		can_transition = false
		get_parent().change_state("MeleeAttack")
