extends Area2D

@onready var animated_sprite = $AnimatedSprite2D
var player = GameData.player
@export var SPEED:int = 300
@export var damage = 5

var acceleration: Vector2 = Vector2.ZERO
var velocity: Vector2 = Vector2.ZERO
var stop = false
func _ready() -> void:
	player = GameData.player

func _physics_process(delta):
	if !stop:
		acceleration = (player.position - position).normalized() * SPEED
	
		velocity += acceleration * delta
		rotation = velocity.angle()
	
		velocity = velocity.limit_length(150)
	
		position += velocity * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
			stop = true
			animated_sprite.play("end")
			await animated_sprite.animation_finished
			queue_free()
	if body.is_in_group("bow_arrow"):
		queue_free()
