extends StaticBody2D

var can_open = false
@export var drop_item_manager = preload("res://Components/Inventory/Items/drop_item_manager.tres")
@onready var note_item = preload("res://Components/Inventory/note_item.tscn")

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("question_shop") && can_open:
		print("open tres")
		open()
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") && !can_open:
		can_open = true

func open():
	$AnimationPlayer.play("open")

func tongTimer():
	$Timer.start()
	var item = drop_item_manager.random_drop_item(100, 100, 100)
	item.append_array(drop_item_manager.random_drop_item(100, 100, 100))
	if item == null:
		return
	for i in range(item.size()):
		var temp = note_item.instantiate()
		var item_temp = item[i].duplicate() 
		if item_temp.has_method("setup"):
			#print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> setup dupliS")
			item_temp.setup()
		temp.item = item_temp
		temp.global_position = global_position
		get_tree().current_scene.add_child(temp)

func _on_timer_timeout() -> void:
	queue_free()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player") && can_open:
		can_open = false
