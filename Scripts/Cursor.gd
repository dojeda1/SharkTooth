extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var is_active = false
@onready var ap = $"%AnimationPlayer"
@onready var sprite = $"%Sprite2D"
var brush_tex = preload("res://VFX/Sprites/brush-Sheet.png")
var forceps_tex = preload("res://VFX/Sprites/forceps-Sheet.png")
var target_tooth

signal entered_tooth

# Called when the node enters the scene tree for the first time.
func _ready():
	State.connect("tooth_check", Callable(self, "_tooth_check"))
	ap.play("idle")
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	global_position = get_global_mouse_position()
	check_click()

func check_click():
	if Input.is_action_just_pressed("mouse_click"):
		is_active = true
		ap.play("brush")
	elif Input.is_action_just_released("mouse_click"):
		is_active = false
		ap.play("idle")

func _tooth_check(dead):
	if dead:
		sprite.texture = forceps_tex
	else:
		sprite.texture = brush_tex


func _on_area_entered(area: Area2D) -> void:
	target_tooth
	emit_signal("entered_tooth", area)
	pass # Replace with function body.
