extends Node2D
@onready var health_bar = $avaterPanel/hpbar
@onready var mana_bar = $avaterPanel/mana
@onready var textHeath_bar = $avaterPanel/hpbar/Node2D/Label
@onready var textMana_bar = $avaterPanel/mana/Node2D/Label
@onready var player = $"../.."
var max_health = 100
var current_health := 100
var max_mana = 100
var current_mana := 100
var hp_recover := 0
var mana_recover := 0


func _physics_process(delta: float) -> void:
	if max_health != player.HP:
		max_health = player.HP
	if max_mana != player.MANA:
		max_mana = player.MANA

func _ready():
	update_health_bar()

func HPup(value: float):
	max_health += int(value)
	current_health += int(value)
	update_health_bar()

func MANAup(value: float):
	max_mana += int(value)
	current_mana += int(value)
	update_health_bar()

func set_max_health_and_mana(value: int, valuemana: int):
	max_health = value
	current_health = value 
	max_mana = valuemana
	current_mana = valuemana
	update_health_bar()

func set_current_health(value: int):
	current_health = clamp(value, 0, max_health)
	update_health_bar()


func update_health_bar():
	health_bar.max_value = max_health
	health_bar.value = current_health
	mana_bar.max_value = max_mana
	mana_bar.value = current_mana
	edit_text_hpbar()

func get_current_heal():
	return current_health

func get_current_mana():
	return current_mana

func use_spell_update_mana(mana_decrece: int):
	print("use spell", mana_decrece)
	current_mana -= mana_decrece
	update_health_bar()
	
func get_hit_update_health(dame: int):
	current_health -= dame
	update_health_bar()

func setManaRecover(value: float):
	mana_recover = int(value)
	
func setHPRecover(value: float):
	hp_recover = int(value)

func _on_recover_hp_timeout() -> void:
	if current_health < max_health:
		current_health += hp_recover
		current_health = min(current_health, max_health)
		#print("Hồi máu:", current_health)
	if current_mana < max_mana:
		current_mana += mana_recover
		current_mana = min(current_mana, max_mana)
		#print("Hồi mana:", current_mana)
	update_health_bar()

func edit_text_hpbar():
	textHeath_bar.text = str(current_health)+"/"+str(max_health)
	textMana_bar.text = str(current_mana)+"/"+str(max_mana)
	
func heal(amount):
	current_health = min(amount + current_health, max_health)
	update_health_bar()

func minhMan(amount):
	current_mana = min(amount + current_mana, max_mana)
	update_health_bar()
