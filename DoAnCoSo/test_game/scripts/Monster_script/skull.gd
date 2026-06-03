extends Monster

var attack_mode = false

func _ready():
	super._ready()

func update_animation():
	if is_hit or attacking:
		return
	if not attacking:
		if velocity.length() > 0:
			if attack_mode:
				sprite.play("attack_idle")
			else:
				sprite.play("move")
		else:
			sprite.play("idle")

func handle_on_hit_box_body_entered(body):
	if body.is_in_group("Player"):  # Gán group cho player là "player"
		in_attack_range = true
		stop = true
		attack_mode = true
