extends Node

signal score_changed(player1_score: int, player2_score: int)
signal timer_changed(time_left: float)
signal turn_changed(player_name: String)

enum Player {
	PLAYER1,
	PLAYER2
}

var current_player = Player.PLAYER1

var turn_time := 15.0
var timer := 0.0

var score_player1 := 0
var score_player2 := 0
var win_score := 3

@onready var field = $"../Field"

func _ready():
	timer = turn_time
	field.goal_scored.connect(goal_scored)
	score_changed.emit(score_player1, score_player2)
	timer_changed.emit(timer)
	turn_changed.emit("P1")

func _process(delta):
	timer -= delta

	timer_changed.emit(timer)

	if timer <= 0:
		switch_turn()

func switch_turn():
	if current_player == Player.PLAYER1:
		current_player = Player.PLAYER2
		turn_changed.emit("P2")
	else:
		current_player = Player.PLAYER1
		turn_changed.emit("P1")
	
	timer = turn_time

func goal_scored(scoring_player: String):
	if scoring_player == "PLAYER1":
		score_player1 += 1
	else:
		score_player2 += 1

	score_changed.emit(score_player1, score_player2)
	check_win()
	reset_positions()

func check_win():
	if score_player1 >= win_score:
		print("PLAYER1 WINS")
		get_tree().paused = true

	if score_player2 >= win_score:
		print("PLAYER2 WINS")
		get_tree().paused = true

func reset_positions():
	print("Resetting 	positions...")
