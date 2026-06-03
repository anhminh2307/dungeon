extends Skill
class_name WindCut

var dame = 20
var mana = 30

func _init(target):
	cooldown = 5.0
	animation_name = "windCut"
	mana_decrease = 30
	texture = preload("res://pixelArt/EditAccets/skills/wind/tile003.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	target.single_shot(animation_name, dame)
