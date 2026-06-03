extends Resource
class_name ItemsManager

@export var items: Array[Item]

func _init() -> void:
	load_all_items_from_folder("res://Components//Inventory//Items")
	#print("all item :" ,items)
	return

func get_all_item_can_use()-> Array:
	return items.filter(func(item): return item is ItemCanUse)

func get_all_items():
	return items

# Gọi hàm này trong editor hoặc runtime để cập nhật danh sách
func load_all_items_from_folder(path: String = "res://Components//Inventory//Items"):
	items.clear()
	var dir := DirAccess.open(path)

	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				if file_name != "." and file_name != "..":
					load_all_items_from_folder(path + "/" + file_name)
			elif file_name.ends_with(".tres"):
				var file_path = path + "/" + file_name
				var res = ResourceLoader.load(file_path)
				if res != null and res is Item:
					items.append(res)
			file_name = dir.get_next()
		dir.list_dir_end()
