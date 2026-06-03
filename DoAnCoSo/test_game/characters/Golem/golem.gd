extends CharacterBody2D

var player = GameData.player
@onready var damage_alert_path = preload("res://Components/damage_popup.tscn")
@onready var sprite = $Sprite2D
@onready var hp_bar = $UI/TextureProgressBar
var direction : Vector2
@export var MAX_HEATH = 1400
@export var DEF = 0
@export var SPEED = 100

var health = MAX_HEATH:
	set(value):
		health = value
		hp_bar.value = value
		if value <= 0:
			hp_bar.visible = false
			find_child("FiniteStateMachine").change_state("Death")
		elif value <= hp_bar.max_value / 2 and DEF == 0:
			DEF = 5
			find_child("FiniteStateMachine").change_state("ArmorBuff")

func _ready() -> void:
	print("GameData.player = ", GameData.player)
	player = GameData.player
	set_physics_process(false)
	hp_bar.max_value = MAX_HEATH
	hp_bar.value = MAX_HEATH
	
func _process(delta):
	if player:
		direction = player.position - position
		if direction.x < 0:
			sprite.flip_h = true
		else:
			sprite.flip_h = false

func _physics_process(delta):
	velocity = direction.normalized() * SPEED
	move_and_collide(velocity * delta)
	
func take_damage(amoust):
	health -= amoust - DEF
	show_dame_amount(amoust - DEF)


func ending():
	await get_tree().create_timer(2).timeout
	$".".free()
	
	
func show_dame_amount(amount: int):
	var damage_alert = damage_alert_path.instantiate()
	damage_alert.set_text(str(amount)) 
	damage_alert.set_text_color(Color.ORANGE_RED)
	$".".add_child(damage_alert)
	damage_alert.global_position = global_position + Vector2(0, -20)

func playLaserAudio():
	AudioManager.play_sound("laser_beam")
