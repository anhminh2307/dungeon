extends Node2D

@export var float_up_distance: float = 50.0
@export var duration: float = 1.5


var start_position: Vector2
var elapsed_time: float = 0.0

func _ready():
	start_position = position

func set_text(damageStr: String):
	$Label.text = damageStr

func set_text_color(color: Color):
	$Label.add_theme_color_override("font_color", color)

func _process(delta):
	elapsed_time += delta
	position.y = start_position.y - float_up_distance * (elapsed_time / duration)
	modulate.a = 1.0 - (elapsed_time / duration)

	if elapsed_time >= duration:
		queue_free()
