extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

@onready var score_label = $"%ScoreLabel"
@onready var teeth_label = $"%BadTeethLabel"
@onready var ui = $"%GameControl"
@onready var menu = $"%MenuControl"
@onready var dark_rect = $"%DarkRect"
@onready var final_score_label = $"%FinalScoreLabel"
@onready var high_score_label = $"%HighScoreLabel"
@onready var rect_timer = $"%RectTimer"
@onready var game_over_sfx = $"%GameOverSFX"
@onready var chomp_sfx = $"%ChompSFX"
@onready var line_edit: LineEdit = %LineEdit
@onready var replay_container: CenterContainer = %ReplayContainer
@onready var score_h_box: HBoxContainer = %ScoreHBox
@onready var submit_button: Button = %SubmitButton
@onready var submit_score_label: Label = %SubmitScoreLabel
#@onready var high_scores: VBoxContainer = %HighScores


@onready var score_fx = $"%ScoreFX"
@onready var cursor = $"%Cursor"
const cash_fx = preload("res://Scenes/CashFX.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	State.reset()
	State.connect("end_game", Callable(self, "_end_game"))
	State.connect("add_cash", Callable(self, "_add_cash"))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	score_label.text = '$' + str(State.score)
	teeth_label.text = str(State.bad_teeth)

func reload():
	State.reset()
	get_tree().reload_current_scene()

func _end_game():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	rect_timer.start()
	play_game_over_sfx()
	final_score_label.text = "$" + str(State.score)
	high_score_label.text = "$" + str(int(State.high_score))
	ui.visible = false
	menu.visible = true
	if State.score > 0:
		score_h_box.visible = true
		submit_score_label.visible = true
		replay_container.visible = false
		line_edit.text = State.player_name
		check_disabled(line_edit.text)
	else:
		score_h_box.visible = false
		submit_score_label.visible = false
		replay_container.visible = true

func _add_cash(amount):
	var cash = cash_fx.instantiate()
	cash.update_text(amount)
	#var pos = cursor.position - (get_viewport_rect().size/2)
	var brush = get_tree().get_first_node_in_group("tooth_brush")
	cash.position = brush.position
	print("cash:", cash.global_position)
	score_fx.add_child(cash)

func play_game_over_sfx():
	game_over_sfx.play()

func check_disabled(new_text):
	if new_text == "":
		submit_button.disabled = true
	else:
		submit_button.disabled = false

func _on_Button_pressed():
	reload()
	pass # Replace with function body.


func _on_RectTimer_timeout():
	dark_rect.visible = true
	chomp_sfx.play()
	pass # Replace with function body.


func _on_submit_button_pressed() -> void:
	var new_name = line_edit.text
	if new_name != "":
		State.player_name = new_name
		State.save_game_data()
		print("PRESSED:", new_name)
		SilentWolf.Scores.save_score(new_name, State.score)
		get_tree().change_scene_to_file("res://addons/silent_wolf/Scores/Leaderboard.tscn")
	pass # Replace with function body.


func _on_line_edit_text_changed(new_text: String) -> void:
	check_disabled(new_text)
	pass # Replace with function body.
