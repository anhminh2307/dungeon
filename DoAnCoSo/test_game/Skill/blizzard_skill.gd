extends Skill
class_name Blizzard
var mana = 50
var dame = 50
func _init(target):
	cooldown = 40
	animation_name = ""
	mana_decrease = mana
	texture = preload("res://pixelArt/EditAccets/skills/skill_5.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	target.blizzard(dame)
