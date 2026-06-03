extends Resource
@export var _buffs : Array[Buff] 


func get_3_buffs() -> Array[Buff]:
	var arr: Array[Buff] = []
	if _buffs.size() == 0:
		return arr
	
	# Nếu _buffs nhỏ hơn 3 thì trả về hết
	var count = min(3, _buffs.size())
	
	while arr.size() < count:
		var buff = random_buff()
		if buff not in arr:
			arr.append(buff)
	return arr

func random_buff() -> Buff:
	if _buffs.size() == 0:
		return null  # Trả về null nếu không có buff nào
	var idx = randi() % _buffs.size()
	return _buffs[idx]
	
func active_buff(buff: Buff, Player: Node):
	match buff.increFor:
		"ATK" :
			Player.ATK += buff.value
			GameData.playerBuffs.append(buff)
		"ATK_SPD":
			Player.ATK_SPD += buff.value
			GameData.playerBuffs.append(buff)
		"DEF":
			Player.DEF += buff.value
			GameData.playerBuffs.append(buff)
		"GOLD":
			GoldManager.collect_gold(buff.value)
			GameData.playerBuffs.append(buff)
		"HP":
			Player.hp_up(buff.value)
			GameData.playerBuffs.append(buff)
		"MANA":
			Player.mana_up(buff.value)
			GameData.playerBuffs.append(buff)
		"HP_RECOVER":
			Player.hp_recover(buff.value)
			GameData.playerBuffs.append(buff)
		"MANA_RECOVER":
			Player.mana_recover(buff.value)
			GameData.playerBuffs.append(buff)
		"SKILL_SCALE":
			Player.SKILL_SCALE += buff.value
			GameData.playerBuffs.append(buff)
		"SPEED":
			Player.SPD += 5
			GameData.playerBuffs.append(buff)
		_:
			print("buff error")
	print("success", GameData.playerBuffs.size())
