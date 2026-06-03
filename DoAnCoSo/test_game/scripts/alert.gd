extends Node2D  # hoặc Control, tùy loại node bạn dùng

@onready var label = $Label

func _ready():
	show_note("Xin chào!")  # Ví dụ gọi thử

func show_note(text: String):
	label.text = text
	label.visible = true
	label.modulate.a = 0.0  # bắt đầu từ trong suốt

	var tween = create_tween()

	# Fade in trong 0.5 giây
	tween.tween_property(label, "modulate:a", 1.0, 0.5)

	# Chờ 1 giây sau khi fade in
	tween.tween_interval(1.0)

	# Fade out trong 0.5 giây
	tween.tween_property(label, "modulate:a", 0.0, 0.5)

	# Ẩn sau khi hoàn tất
	tween.tween_callback(func(): label.visible = false)
