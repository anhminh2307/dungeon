extends CharacterBody2D

@onready var damage_alert_path = preload("res://Components/damage_popup.tscn")
@export var MAX_HEATH = 700
@export var DEF = 0
@export var SPEED = 500
@onready var hp_bar = $UI/TextureProgressBar
@onready var spell = $FiniteStateMachine/Spell
var player
var direction : Vector2


var health = MAX_HEATH:
	set(value):
		health = value
		hp_bar.value = value
		if value <= 0:
			hp_bar.visible = false
			find_child("FiniteStateMachine").change_state("Death")
		elif value <= hp_bar.max_value / 2 and DEF == 0:
			DEF = 2
			spell.time_to_spawn_skill_limit = 5
			
			

func _ready() -> void:
	print("GameData.player = ", GameData.player)
	player = GameData.player
	set_physics_process(false)
	hp_bar.max_value = MAX_HEATH
	hp_bar.value = MAX_HEATH


func _process(delta):
	if player:
		var player_pos = player.position
		var my_pos = position
		direction = player_pos - my_pos

		$Sprite2D3.flip_h = direction.x > 0
	else:
		print("⚠️ player is null")


func _physics_process(delta):
	if player:
		direction = player.position - position
	print(player.position)
	velocity = direction.normalized() * SPEED
	move_and_collide(velocity * delta)
	
func take_damage(amoust):
	health -= amoust - DEF
	show_dame_amount(amoust - DEF)

func show_dame_amount(amount: int):
	var damage_alert = damage_alert_path.instantiate()
	damage_alert.set_text(str(amount)) 
	damage_alert.set_text_color(Color.ORANGE_RED)
	$".".add_child(damage_alert)
	damage_alert.global_position = global_position + Vector2(0, -20)
