extends ItemCanUse
class_name heal_item
@export var heal_amount := 20

func using(target):
	if target and target.has_method("heal"):
		target.heal(heal_amount)
