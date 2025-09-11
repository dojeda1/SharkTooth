extends Camera2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
#var is_zooming = false


# Called when the node enters the scene tree for the first time.
#func _ready():
#  pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#  pass

var smooth_zoom = zoom
var target_zoom = Vector2(10,10)
var smooth_offset = Vector2(0, 0)
var target_offset = Vector2(0, 40)

const ZOOM_SPEED = 0.5

func _ready():
	State.connect("end_game", Callable(self, "_end_game"))
	pass

func begin_zoom():
	var tween: Tween = get_tree().create_tween().set_ease(Tween.EASE_IN)
	tween.set_parallel()
	tween.tween_property(self, "zoom", target_zoom, ZOOM_SPEED).from(smooth_zoom)
	tween.tween_property(self, "offset", target_offset, ZOOM_SPEED).from(smooth_offset)

func _end_game():
	begin_zoom()
