extends CanvasLayer

@onready var player1_score: Label = $HUD/Player1Score
@onready var player2_score: Label = $HUD/Player2Score
@onready var timer_label: Label = $HUD/Timer
@onready var current_turn: Label = $HUD/CurrentTurn

@onready var game_manager = $"../GameManager"


func _ready():
	game_manager.score_changed.connect(_on_score_changed)
	game_manager.timer_changed.connect(_on_timer_changed)
	game_manager.turn_changed.connect(_on_turn_changed)
	_on_score_changed(
		game_manager.score_player1,
		game_manager.score_player2
	)
	_on_timer_changed(game_manager.timer)
	_on_turn_changed("P1")

func _on_score_changed(p1, p2):
	player1_score.text = str(p1)
	player2_score.text = str(p2)


func _on_timer_changed(time_left):
	timer_label.text = "Time:\n" + str(ceil(time_left))

func _on_turn_changed(player_name):
	current_turn.text = player_name
