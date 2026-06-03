extends Node2D

@onready var question = $StaticBody2D/Sprite2D

var in_range_shop = false
var shop_is_open = false
var player

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("question_shop") && in_range_shop:
		#print("tog f")
		if !shop_is_open:
			shop_is_open = true
			GameData.is_shoping = true
			player.open_shop()
		else:
			player.close_shop()
			GameData.is_shoping = false
			shop_is_open = false


func _ready() -> void:
	question.visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		player = body
		in_range_shop = true
		question.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		player = null
		in_range_shop = false
		question.visible = false
