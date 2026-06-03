extends Monster

@export var charge_time: float = 0.5
var charge_timer = 0.0
var is_charging = false



func _ready():
	super._ready()
	$HealBar.set_max_health(MAX_HEAL)
func _physics_process(delta):
	if is_die:
		return
	
	if not is_charging:
		# Nếu trong phạm vi nổ thì bắt đầu charge
		if global_position.distance_to(player.global_position) < 50:
			start_charge()
		else:
			move_towards_player(delta)
	else:
		# Nếu người chơi chạy quá xa thì hủy charge
		if global_position.distance_to(player.global_position) > 70:
			cancel_charge()
			return
		
		# Đếm ngược charge
		charge_timer -= delta
		if charge_timer <= 0:
			die()


func start_charge():
	if is_charging:
		return
	is_charging = true
	charge_timer = charge_time
	sprite.play("charge")
	sprite.frame = 0

func explode():
	if is_die:
		return
	is_charging = false
	die()

func die():
	if is_die:
		return
	is_die = true
	sprite.play("attack")
	await $AnimatedSprite2D.animation_finished
	if global_position.distance_to(player.global_position) < 50:
		player.take_damage(ATK)
	sprite.play("die")
	await $AnimatedSprite2D.animation_finished
	emit_signal("enemy_died")
	queue_free()

func move_towards_player(delta):
	nav_agent.target_position = player.global_position

	if nav_agent.is_navigation_finished():
		velocity = Vector2.ZERO
	else:
		var next_path = nav_agent.get_next_path_position()
		var direction = (next_path - global_position).normalized()
		var move_velocity = direction * speed
		nav_agent.set_velocity(move_velocity)

	sprite.flip_h = player.global_position.x < global_position.x
	sprite.play("move")

func cancel_charge():
	is_charging = false
	charge_timer = 0.0
	sprite.play("move")
