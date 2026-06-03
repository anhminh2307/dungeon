extends TextureButton

@onready var cooldown = $Cooldown
@onready var key = $Key
@onready var time = $Time
@onready var timer = $Timer
@onready var mana = $mana
var skill = null

var change_key = "":
	set(value):
		change_key = value
		key.text = value
		
		shortcut = Shortcut.new()
		var input_key = InputEventKey.new()
		input_key.keycode = value.unicode_at(0)
		
		shortcut.events = [input_key]
		
func _ready():
	change_key = "1"
	cooldown.max_value = timer.wait_time
	set_process(false)
	
func _process(_delta):
	time.text = "%3.1f" % timer.time_left
	cooldown.value = timer.time_left
		

func _on_pressed() -> void:
	if SkillManager.is_skill_cast() || SkillManager.is_bowing_arrow || !enough_to_cast_skill():
		return
	if skill != null:
		SkillManager.set_cast_skill(true)
		skill.cast_spell(owner)
		timer.start()
		disabled = true
		set_process(true)

func _on_timer_timeout() -> void:
	disabled = false
	time.text = ""
	cooldown.value = 0
	set_process(false)

func enough_to_cast_skill():
	return GameData.player_hp_bar.get_current_mana() - int(mana.text) >= 0
