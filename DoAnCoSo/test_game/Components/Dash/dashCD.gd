extends Node2D

@onready var progress_bar = $TextureProgressBar

var duration := 3.0
var elapsed := 0.0
var is_running := false

func _ready() -> void:
	$Sprite2D.self_modulate = Color("ffffff")
	progress_bar.value = 100

func start_timer():
	elapsed = 0.0
	is_running = true
	progress_bar.value = 0

func _process(delta: float) -> void:
	if is_running:
		elapsed += delta
		var percent = clamp(elapsed / duration, 0, 1)
		progress_bar.value = percent * progress_bar.max_value
		
		if elapsed >= duration:
			is_running = false
	if progress_bar.value >= 100:
		$Sprite2D.self_modulate = Color("ffffff")
	else:
		$Sprite2D.self_modulate = Color("6d6d6d")
