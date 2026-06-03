extends State
@onready var colli = $"../../CollisionShape2D"
@onready var portal = preload("res://Components/golem_teleport.tscn")
func enter():
	super.enter()
	animation_player.play("death")
	await animation_player.animation_finished
	animation_player.play("boss_slained")
	var temp = portal.instantiate()
	temp.position = Vector2(813,40)
	var newcanva = CanvasLayer.new()
	newcanva.add_child(temp)
	get_tree().current_scene.add_child(newcanva)
	colli.disabled = true
	$"../../shadow".visible = false
