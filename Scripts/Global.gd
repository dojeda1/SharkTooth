extends Node


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

# Load the custom images for the mouse cursor.
#var arrow = load("res://VFX/Sprites/brush-Sheet.png")
#var beam = load("res://beam.png")
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	# Changes only the arrow shape of the cursor.
	# This is similar to changing it in the project settings.
#    Input.set_custom_mouse_cursor(arrow)

	# Changes a specific shape of the cursor (here, the I-beam shape).
#    Input.set_custom_mouse_cursor(beam, Input.CURSOR_IBEAM)
	SilentWolf.configure({
		"api_key": "EUq3QoSKHb7vGEUY7c0yc9p5F6PZcyZF472nLKJZ",
		"game_id": "SharkDentist",
		"log_level": 1
	})

	SilentWolf.configure_scores({
		"open_scene_on_close": "res://Scenes/World.tscn"
	})
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#  pass

func rand(x, y):
	rng.randomize()
	return rng.randf_range(x,y)
