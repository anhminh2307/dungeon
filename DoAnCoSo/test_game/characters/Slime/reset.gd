extends State

var can_translate = false

func enter():
	super.enter()
	animation_player.play("idle")
	$Timer.start()


func transition():
	if can_translate:
		get_parent().change_state("Idle")

func _on_timer_timeout() -> void:
	can_translate = true
