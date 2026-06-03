extends Skill
class_name Rooks

var dame = 20
var mana = 40

func _init(target):
	cooldown = 10.0
	animation_name = "rook"
	mana_decrease = mana
	texture = preload("res://pixelArt/EditAccets/skills/rooks/tile001.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	target.radial(30)
