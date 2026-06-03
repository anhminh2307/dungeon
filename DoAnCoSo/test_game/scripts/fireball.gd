extends Skill
class_name FireBall

var dame : float = 15
var mana : int = 10

func _init(target):
	cooldown = 2.0
	animation_name = "fire"
	mana_decrease = mana
	texture = preload( "res://pixelArt/EditAccets/skills/fireBall/tile000.png")
	super._init(target)
	
func cast_spell(target):
	super.cast_spell(target)
	target.multi_shot(3, 0.2, animation_name, dame)
