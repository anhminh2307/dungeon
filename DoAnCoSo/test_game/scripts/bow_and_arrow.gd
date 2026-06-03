extends CharacterBody2D
var SPEED= 300
var DAME = 15
var ROTA: float
var POS: Vector2
var DIR: float

func _ready():
	global_position = POS
	global_rotation = ROTA
	
func _physics_process(_delta: float):
	velocity = Vector2(SPEED, 0).rotated(DIR)
	move_and_slide()
	
	if velocity.x == 0 || velocity.y == 0:
		queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		if body.has_method("take_damage"):
			body.take_damage(DAME)
			queue_free()
	if body.is_in_group("boss"):
		if body.has_method("take_damage"):
			body.take_damage(DAME)
			queue_free()
	
