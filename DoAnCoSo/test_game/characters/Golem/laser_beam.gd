extends State
@onready var pivot = $"../../Skill"
@onready var previous_cast = $"../../Skill/ColorRect"
@onready var hit_box = $"../../Skill/CollisionShape2D"
var can_transition: bool = false
@export var Damage_laser = 20
var already_hit = []
func _ready() -> void:
	previous_cast.visible = false
	hit_box.disabled = true

func enter():
	super.enter()
	already_hit.clear()
	await play_animation("laser_cast")
	await play_animation("laser")
	can_transition = true
 
func play_animation(anim_name):
	animation_player.play(anim_name)
	await animation_player.animation_finished

func set_target():
	previous_cast.visible = true
	pivot.rotation = (owner.direction - pivot.position).angle()
 
func transition():
	if can_transition:
		can_transition = false
		get_parent().change_state("Dash")

func show_previout_hitbox():
	previous_cast.visible = true

func mid_cast_lazer():
	previous_cast.visible = false
	hit_box.disabled = false

func end_cast_lazer():
	hit_box.disabled = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and body not in already_hit:
		if body.has_method("take_damage"):
			body.take_damage(Damage_laser, self)
			already_hit.append(body)
			
