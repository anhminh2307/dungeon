extends Skill
class_name Teleport
var mana = 30

func _init(target):
	cooldown = 20
	animation_name = ""
	mana_decrease = mana
	texture = preload("res://pixelArt/EditAccets/skills/tele_icon.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	GameData.is_cast_skill_teleport = true
	target.teleport()
