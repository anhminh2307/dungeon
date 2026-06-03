extends State
 
var can_transition: bool = false
 
func enter():
	super.enter()
	animation_player.play("glowing")
	await dash()
	can_transition = true
 
func dash():
	var tween = create_tween()
	var direction = owner.position - player.position
	var opposite_pos = owner.position + direction * 1.5
	tween.tween_property(owner, "position", opposite_pos, 0.4)  
	await tween.finished
 
func transition():
	if can_transition:
		can_transition = false
		get_parent().change_state("Follow")
