extends ItemCanUse
class_name mana_item
@export var mana_heal_amount := 20

func using(target):
		if target and target.has_method("minhMan"):
			target.minhMan(mana_heal_amount)
