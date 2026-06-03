extends Skill
class_name HealOrMinhMan
var mana = 0
func _init(target):
	cooldown = 30
	animation_name = ""
	mana_decrease = mana
	texture = preload("res://pixelArt/EditAccets/skills/skill_4.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	target.skill_healing()
