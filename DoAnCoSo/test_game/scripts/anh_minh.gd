extends CharacterBody2D
class_name Monster
signal enemy_died
@export var speed = 22
@export var MAX_HEAL = 200
@export var ATK = 15
@export var attack_cooldown : float = 1

@onready var sprite = $AnimatedSprite2D
@onready var hpbar = $HealBar
@onready var attack_hitbox = $hitBox
@onready var gold_path = preload("res://Components/gold.tscn")
@onready var damage_alert_path = preload("res://Components/damage_popup.tscn")
@onready var nav_agent = $NavigationAgent2D
@onready var note_item = preload("res://Components/Inventory/note_item.tscn")
#temp test
@onready var dropItem = preload("res://Components/Inventory/note_item.tscn")

var player = GameData.player
var is_hit = false
var is_die = false
var attacking = false
var stop = false
var in_attack_range = false
var attack_timer = 0.0


func _ready():
	hpbar.set_current_health(MAX_HEAL)
	sprite.animation_finished.connect(_on_animation_finished)
	var world = get_tree().current_scene.find_child("Player")
	nav_agent.target_position = player.global_position


func _physics_process(_delta):

	if player && !is_die && !attacking && !is_hit && !stop:
		nav_agent.target_position = player.global_position

		if nav_agent.is_navigation_finished():
			velocity = Vector2.ZERO
		else:
			var next_path = nav_agent.get_next_path_position()
			var direction = (next_path - global_position).normalized()
			var ma_velocity = direction * speed
			nav_agent.set_velocity(ma_velocity)

		sprite.flip_h = player.global_position.x < global_position.x
		sprite.play("move")
		
	#đánh liên tục 
	if in_attack_range and !is_die:
		attack_timer -= _delta
		if attack_timer <= 0:
			attack_timer = attack_cooldown
			attack()
	velocity = Vector2.ZERO
	if !is_die:
		$AnimatedSprite2D.flip_h = player.global_position.x < global_position.x

func take_damage(damage_amount: int):
	if is_hit:                                                          
		return # tránh bị spam đòn
	if is_die:
		return
	if(hpbar.get_curent_heal() - damage_amount <= 0):
		hpbar.get_hit_update_health(damage_amount)
		show_dame_amount(damage_amount)
		die()
		return
	is_hit = true
	hpbar.get_hit_update_health(damage_amount)
	show_dame_amount(damage_amount)
	if !attacking:
		sprite.play("hurt")
		await get_tree().create_timer(0.2).timeout
	is_hit = false

func die ():
	is_die = true
	sprite.play("die")
	$".".remove_child(hpbar)
	$".".remove_child($CollisionShape2D)
	$".".remove_child($hitBox)
	$".".remove_child($NavigationAgent2D)
	#$".".player = 10
	if gold_path:
		var gold = gold_path.instantiate()
		gold.global_position = position  # Đặt vàng ở vị trí quái
		get_tree().current_scene.add_child(gold)  # Thêm vàng vào parent (scene không bị xoá)
		var item = DropTable.new().random_drop_item(10,60,70)
		if item == null:
			return
		for i in range(item.size()):
			var temp = note_item.instantiate()
			var item_temp = item[i].duplicate() 
			if item_temp.has_method("setup"):
				item_temp.setup()
			temp.item = item_temp
			temp.global_position = global_position
			get_tree().current_scene.add_child(temp)
	await get_tree().create_timer(2.0).timeout
	emit_signal("enemy_died")
	call_deferred("queue_free")

func show_dame_amount(amount: int):
	var damage_alert = damage_alert_path.instantiate()
	damage_alert.set_text(str(amount)) 
	$".".add_child(damage_alert)
	damage_alert.global_position = global_position + Vector2(0, -20)

func attack():
	if is_die:
		return
	attacking = true
	$AnimatedSprite2D.play("attack")
	if player and player.has_method("take_damage"):
		player.take_damage(ATK, self)

func update_animation():
	if is_hit or attacking:
		return
	if not attacking:
		if velocity.length() > 0:
			sprite.play("move")
		else:
			sprite.play("idle")

func _on_animation_finished():
	if sprite.animation == "attack":
		attacking = false
		update_animation()
	if sprite.animation == "move":
		update_animation()
	if sprite.animation == "hurt":
		update_animation()
	
func _on_hit_box_body_entered(body):
	handle_on_hit_box_body_entered(body)

func handle_on_hit_box_body_entered(body):
	if body.is_in_group("Player"):  # Gán group cho player là "player"
		in_attack_range = true
		stop = true

func _on_hit_box_body_exited(body: Node2D) -> void:
	handle_on_hit_box_body_exited(body)

func handle_on_hit_box_body_exited(body):
	if body.is_in_group("Player"):
		in_attack_range = false
		stop = false


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	move_and_slide()
