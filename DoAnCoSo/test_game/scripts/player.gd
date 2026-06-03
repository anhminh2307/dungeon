extends CharacterBody2D

@onready var hitbox = $AttackHitbox
@onready var sprite = $AnimatedSprite2D
@onready var hpbar = $UI/Hpbar
@onready var ghost_timer = $ghost_timer
@onready var inventory = $UI_inventory
@onready var dash_ui = $UI/Panel/Dash
@onready var shop = $Cence_shoping
@onready var teleblink = preload("res://Components/blink.tscn")
@onready var blizzard_scence = preload("res://Skill/blizzard.tscn")

@export var SPD: float = 100
@export var ATK:float = 2000
@export var DEF = 0
@export var HP = 200
@export var MANA = 300
@export var HP_RECOVER = 0
@export var MANA_RECOVER = 0
@export var ATK_SPD:float = 1
@export var CRIT: float = 0
@export var SKILL_SCALE: float = 1
@export var friction = 900.0
@export var dashSpeed = 500.0
@export var inventory_manager: Inventory
@export var projecttile_node : PackedScene
@export var projecttile_node_2: PackedScene
@export var ghost_node : PackedScene
@onready var damage_alert_path = preload("res://Components/damage_popup.tscn")
@onready var tileMa = preload("res://world.tscn")
var BOWA_PATH = preload("res://Components/bow_and_arrow.tscn")
var already_hit = []


var attacking = false
var is_hit = false
var current_speed = SPD
var can_dash = true
var dash_direction = Vector2()
var dash_velocity = Vector2.ZERO
var is_dashing = false
var THORN_BUFF = false
var LIFESTEAL_BUFF = false
var is_pause_scence = false
@onready var MAGIC_BALL = preload("res://Skill/magic_ball.tscn").instantiate()

func _ready():
	GameData.player_hp_bar = $UI/Hpbar
	sprite.animation_finished.connect(_on_animation_finished)
	hpbar.set_max_health_and_mana(HP, MANA)
	hpbar.hp_recover = HP_RECOVER
	hpbar.mana_recover = MANA_RECOVER


func _process(_delta):
	#print(SkillManager.is_skill_cast())
	if Input.is_action_just_pressed("attack") and not attacking:
		attack()
	if Input.is_action_just_pressed("BowA"):
		bow_A()

func _physics_process(_delta):
	if hpbar.current_health <= 0:
		sprite.play("die")
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_file("res://menu luc chet/death_menu.tscn")
	var direction = Vector2.ZERO
	if Input.is_action_pressed("right"):
		direction.x += 1
	if Input.is_action_pressed("left"):
		direction.x -= 1
	if Input.is_action_pressed("down"):
		direction.y += 1
	if Input.is_action_pressed("up"):
		direction.y -= 1

	if Input.is_action_pressed("shift") && !attacking && can_dash:
		var dash_direction = direction.normalized()
		if dash_direction != Vector2.ZERO:
			ghost_timer.start()
			dash_velocity = (dash_direction * dashSpeed)/1.5
			is_dashing = true
			can_dash = false
			dash_ui.start_timer()
			$DashCD.start()
	if is_dashing:
		dash_velocity = dash_velocity.move_toward(Vector2.ZERO, friction * _delta)
		if dash_velocity.length() < 5:
			dash_velocity = Vector2.ZERO
			is_dashing = false
			ghost_timer.stop()
	
	if direction.length() > 0:
		direction = direction.normalized()

	velocity = direction * current_speed + dash_velocity
	move_and_slide()

	var mouse_position = get_global_mouse_position()
	sprite.flip_h = mouse_position.x < global_position.x

	update_animation()

func add_ghost():
	var ghost = ghost_node.instantiate()
	ghost.set_property(global_position, sprite.scale, sprite.flip_h)
	get_tree().current_scene.call_deferred("add_child", ghost)


func attack():
	if attacking || SkillManager.is_skill_cast():
		return
	attacking = true
	already_hit.clear()
	SkillManager.is_bowing_arrow = true
	current_speed = current_speed * 0.5
	AudioManager.play_sound("slash")
	var direction = (get_global_mouse_position() - global_position).normalized()
	$AttackHitbox.rotation = direction.angle()
	$AttackHitbox.monitoring = true
	sprite.play("attack",ATK_SPD)


func update_animation():
	if is_hit or attacking:
		return
	if not attacking:
		current_speed = SPD
		if velocity.length() > 0:
			sprite.play("move")
		else:
			sprite.play("idle")

func _on_animation_finished():
	if sprite.animation == "attack":
		attacking = false
		SkillManager.is_bowing_arrow = false
		hitbox.monitoring = false  # Tắt hitbox
		# Dừng animation sau khi tấn công, không chuyển lại "idle" nếu muốn đứng yên
		update_animation()
	if sprite.animation == "bowA":
		attacking = false
		SkillManager.is_bowing_arrow = false
		update_animation()
	if sprite.animation == "margeA":
		attacking = false
		update_animation()

func _on_attack_hitbox_body_entered(body):
	var is_crit = randf() < CRIT
	var dame = ATK
	if is_crit:
		dame = dame * 1.5
	if attacking and body.is_in_group("enemies") and body not in already_hit:
		if body.has_method("take_damage"):
			body.take_damage(dame)
			already_hit.append(body)
	if attacking and body.is_in_group("boss") and body not in already_hit:
		if body.has_method("take_damage"):
			body.take_damage(dame)
			already_hit.append(body)
	if LIFESTEAL_BUFF == true:
		hpbar.heal(dame * 0.05)

func bow_A():
	if attacking || SkillManager.is_skill_cast():
		return
	attacking = true
	SkillManager.is_bowing_arrow = true
	AudioManager.play_sound("bowA")
	sprite.play("bowA")
	await get_tree().create_timer(.5).timeout
	var shot = BOWA_PATH.instantiate()
	var offset = Vector2.RIGHT * 16  # Vector2.LEFT = Vector2(-1, 0)

	var start_pos = $AttackHitbox/CollisionShape2D.global_position + offset
	var mouse_pos = get_global_mouse_position()
	var direction_vector = (mouse_pos - start_pos).normalized()

	shot.POS = start_pos
	shot.DIR = direction_vector.angle()
	shot.ROTA = shot.DIR
	get_parent().add_child(shot)
	
func take_damage(amouse, enm = null):
	if is_hit :
		return
	is_hit = true
	amouse -= DEF
	if amouse < 0:
		amouse = 1
	current_speed = 0
	GameData.player_hp_bar.get_hit_update_health(amouse)
	show_dame_amount(amouse)
	if !attacking:
		sprite.play("hurt")
		AudioManager.play_sound("hurt")
		await sprite.animation_finished
	if THORN_BUFF == true:
		print("ENEMI : ", enm)
		if enm != null and enm.has_method("take_damage"):
			print("Enemy valid and has take_damage method")
			enm.take_damage(amouse * 0.35)
		else:
			print("Enemy invalid or missing method")
	is_hit = false
	current_speed = SPD
	
## skill class
func single_shot(animation_name = "fire", dame: float = 10):
	var moust_point = get_global_mouse_position()
	print(SkillManager.is_skill_cast())
	if attacking:
		return
	attacking = true
	current_speed = current_speed * 0.3
	sprite.play("margeA")
	await get_tree().create_timer(.4).timeout
	var projectile = projecttile_node_2.instantiate()	
	projectile.dame = dame + dame * (SKILL_SCALE / 100)
	projectile.number_to_penetration = 5
	projectile.play(animation_name)
	projectile.position = global_position
	projectile.direction = (moust_point - global_position).normalized()
	get_tree().current_scene.call_deferred("add_child", projectile)
	AudioManager.play_sound(animation_name)
	await get_tree().create_timer(.2).timeout
	SkillManager.set_cast_skill(false)

func multi_shot(count: int = 3, delay:float = 0.3, animation_name = "fire", dame: float = 10):
	for i in range(count):
		if attacking:
			return
		attacking = true
		sprite.play("margeA")
		await get_tree().create_timer(.4).timeout
		var projectile = projecttile_node.instantiate()
		projectile.dame = dame + dame * (SKILL_SCALE / 100)
		projectile.play(animation_name)
		var moust_point = get_global_mouse_position()
		projectile.position = global_position
		projectile.direction = (moust_point - global_position).normalized()
		get_tree().current_scene.call_deferred("add_child", projectile)
		AudioManager.play_sound("fire")
		await get_tree().create_timer(delay).timeout
	SkillManager.set_cast_skill(false)
	
func angled_shot (angle, i):
	var projectile = projecttile_node.instantiate()
	if i % 2 == 0:
		projectile.play("rook")
		projectile.dame = 20 + 20 * (SKILL_SCALE / 100)
	else:
		projectile.play("fire")
		projectile.dame = 30 + 30 * (SKILL_SCALE / 100)
	projectile.position = global_position
	projectile.direction = Vector2(cos(angle), sin(angle))
	
	get_tree().current_scene.call_deferred("add_child", projectile)
	
func radial(count):
	if attacking:
		return
	attacking = true
	sprite.play("spell_A_1")
	await sprite.animation_finished
	for i in range(count):
		angled_shot( (float(i) / count ) * 2.0 * PI, i )
	SkillManager.set_cast_skill(false)
	print("cast skill 3 succ" + str(SkillManager.is_skill_cast()))
	attacking = false
	
func show_dame_amount(amount: int):
	var damage_alert = damage_alert_path.instantiate()
	damage_alert.set_text(str(amount)) 
	$".".add_child(damage_alert)
	damage_alert.global_position = global_position + Vector2(0, -20)
	
func mana_recover(value: float):
	MANA_RECOVER += int(value)
	hpbar.setManaRecover(value)

func mana_up(value: float):
	MANA += int(value)
	hpbar.MANAup(value)

func hp_recover(value: float):
	HP_RECOVER += int(value)
	hpbar.setHPRecover(value)
	
func hp_up(value: float):
	HP += int(value)
	hpbar.HPup(value)


func _on_dash_cd_timeout() -> void:
	can_dash = true
	dash_ui.is_running = false

func _on_ghost_timer_timeout() -> void:
	add_ghost()

func collect(item: Item):
	inventory_manager.insert(item)

func heal(amount):
	print("heal ròi nha")
	hpbar.heal(amount)

func minhMan(amount):
	hpbar.minhMan(amount)

func open_shop():
	shop.open()

func close_shop():
	shop.close()


# equipemnt 
func equip_item(equip):
	print("equip được áp dụng")
	if equip == null:
		print("equip is null to use")
		return
	if equip is Weapons:
		ATK += equip.main_stat
	elif equip is Helmet:
		DEF += equip.main_stat
	elif equip is Armor:
		HP += equip.main_stat
	elif equip is Shoe:
		SPD += equip.main_stat
		current_speed = SPD
	else:
		print("not equip ")
		return
	add_sub_stat(equip.sub_stat_1, equip.sub_stat_type_1)
	add_sub_stat(equip.sub_stat_2, equip.sub_stat_type_2)
	add_special_buff(equip.special_eff)

func add_sub_stat(sub, type):
	match type:
		"ATK":
			ATK += sub
			return
		"HP":
			HP += sub
			return
		"DEF":
			DEF += sub
			return
		"MANA":
			MANA += sub
			return
		"SPD":
			SPD += sub
			current_speed = SPD
			return
		"CRIT":
			CRIT += sub
			return
		_:
			print("lỡi thêm sub stat")
	return
	
func add_special_buff(eff: SpecialEffect):
	if eff == null:
		print("vũ khí không eff")
		return
	match eff.name:
		"ATK":
			ATK += eff.power
		"GOLD":
			GoldManager.is_buffer = true
			return
		"HP":
			HP += eff.power
			return
		"HP_REGE":
			HP_RECOVER += eff.power
			return
		"DEF":
			DEF += eff.power
			return
		"MANA":
			MANA += eff.power
			return
		"THORN":
			THORN_BUFF = true
			return
		"CRIT":
			CRIT += eff.power
			return
		"LIFESTEAL":
			LIFESTEAL_BUFF = true
			return
		"SKILL_SCALE":
			SKILL_SCALE += eff.power
			return
		"MAGIC_BALL":
			add_child(MAGIC_BALL)
			return
		_:
			print("No eff")


func remove_equip(equip):
	print("remove equip được áp dụng")
	if equip == null:
		print("equip is null to remove")
		return
	if equip is Weapons:
		ATK -= equip.main_stat
	elif equip is Helmet:
		DEF -= equip.main_stat
	elif equip is Armor:
		HP -= equip.main_stat
	elif equip is Shoe:
		SPD -= equip.main_stat
		current_speed = SPD
	else:
		print("not valid equip")
		return

	# Đảm bảo chỉ số không âm
	ATK = max(0, ATK)
	DEF = max(0, DEF)
	HP = max(0, HP)
	SPD = max(0, SPD)

	remove_sub_stat(equip.sub_stat_1, equip.sub_stat_type_1)
	remove_sub_stat(equip.sub_stat_2, equip.sub_stat_type_2)
	remove_special_buff(equip.special_eff)

func remove_sub_stat(sub, type):
	match type:
		"ATK":
			ATK -= sub
			ATK = max(0, ATK)
		"HP":
			HP -= sub
			HP = max(0, HP)
		"DEF":
			DEF -= sub
			DEF = max(0, DEF)
		"MANA":
			MANA -= sub
			MANA = max(0, MANA)
		"SPD":
			SPD -= sub
			SPD = max(0, SPD)
			current_speed = SPD
		"CRIT":
			CRIT -= sub
			CRIT = max(0, CRIT)
		_:
			print("Lỗi gỡ sub stat")

func remove_special_buff(eff: SpecialEffect):
	if eff == null:
		print("vũ khí không có eff để gỡ")
		return
	match eff.name:
		"ATK":
			ATK -= eff.power
			ATK = max(0, ATK)
		"GOLD":
			GoldManager.is_buffer = false
		"HP":
			HP -= eff.power
			HP = max(0, HP)
		"HP_REGE":
			HP_RECOVER -= eff.power
			HP_RECOVER = max(0, HP_RECOVER)
		"DEF":
			DEF -= eff.power
			DEF = max(0, DEF)
		"MANA":
			MANA -= eff.power
			MANA = max(0, MANA)
		"THORN":
			THORN_BUFF = false
		"CRIT":
			CRIT -= eff.power
			CRIT = max(0, CRIT)
		"LIFESTEAL":
			LIFESTEAL_BUFF = false
		"SKILL_SCALE":
			SKILL_SCALE -= eff.power
			SKILL_SCALE = max(0, SKILL_SCALE)
		"MAGIC_BALL":
			remove_child(MAGIC_BALL)
		_:
			print("Không có eff hợp lệ để gỡ")

func teleport():
	GameData.is_cast_skill_teleport = true
	$Blink.visible = true
	GameData.is_active_tele = true 
	
func blizzard(dame: int):
	var skill = blizzard_scence.instantiate()
	skill.global_position = get_global_mouse_position()
	get_tree().current_scene.call_deferred("add_child", skill)
	SkillManager.is_casting_skill = false

func get_equipment_slot():
	return $UI_inventory.equipments_slot


func skill_healing():
	if attacking:
		return
	attacking = true
	var rng = randi() % 2
	match rng:
		1:
			print("heal skill")
			$AnimatedSprite2D.play("heal")
			await $AnimatedSprite2D.animation_finished
			heal(50)
		2:
			print("mana skill")
			$AnimatedSprite2D.play("minhMan")
			await $AnimatedSprite2D.animation_finished
			minhMan(50)
	SkillManager.is_casting_skill = false
	attacking = false
