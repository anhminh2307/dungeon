extends Resource
class_name Skill

var cooldown : float
var mana_decrease : int
var texture : Texture2D
var animation_name : String

func _init(target):
	target.cooldown.max_value = cooldown
	target.texture_normal = texture
	target.timer.wait_time = cooldown
	target.mana.text = str(mana_decrease)

func activate(_scene_tree):
	pass

func cast_spell(target):
	print(animation_name + "cast from" + target.name + str(mana_decrease))
	GameData.player_hp_bar.use_spell_update_mana(mana_decrease)
