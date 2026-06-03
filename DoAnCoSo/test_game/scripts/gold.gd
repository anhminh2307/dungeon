extends Node2D

var value: int 
@onready var alert = $VBoxContainer/Label

func _ready() -> void:
	$VBoxContainer.visible = false
	$CharacterBody2D/AnimatedSprite2D.visible = false
	$CharacterBody2D/AnimationPlayer.animation_finished.connect(_on_animation_finished)
	var rng = RandomNumberGenerator.new()
	value = rng.randi_range(1, 10)
	print("Random value:", value)
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		GoldManager.collect_gold(value)
		AudioManager.play_sound("collect_gold")
		alert.text = "+" + str(value)
		$VBoxContainer.visible = true
		await get_tree().create_timer(0.2).timeout
		call_deferred("queue_free")

func _on_animation_finished(anim_name: String) -> void:
	if anim_name == "Bounce":
		$CharacterBody2D/Sprite2D.visible = false
		$CharacterBody2D/AnimatedSprite2D.visible = true
		$CharacterBody2D/AnimatedSprite2D.play("default")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
