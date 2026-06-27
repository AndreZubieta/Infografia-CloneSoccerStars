extends Node

signal score_changed(player1_score: int, player2_score: int)
signal timer_changed(time_left: float)
signal turn_changed(player_name: String)
signal goal_event(scoring_player: String, next_player: GameTypes.Player)

var current_player = GameTypes.Player.PLAYER1

var turn_time := 15.0
var timer := 0.0

var score_player1 := 0
var score_player2 := 0	
var win_score := 3

@onready var field = $"../Field"
# @onready var discs = get_tree().get_nodes_in_group("discs")

func _ready():
	timer = turn_time
	field.goal_scored.connect(goal_scored)

	print("connecting to discs")
	call_deferred("_connect_discs")
	
	score_changed.emit(score_player1, score_player2)
	timer_changed.emit(timer)
	turn_changed.emit("P1")


func _process(delta):
	timer -= delta
	timer_changed.emit(timer)

	if timer <= 0:
		switch_turn()

func switch_turn(force_player = null):

	if force_player != null:
		current_player = force_player
	else:
		if current_player == GameTypes.Player.PLAYER1:
			current_player = GameTypes.Player.PLAYER2
		else:
			current_player = GameTypes.Player.PLAYER1

	timer = turn_time
	turn_changed.emit(_get_player_name(current_player))
	timer_changed.emit(timer)

func goal_scored(scoring_player: String):

	if scoring_player == "PLAYER1":
		score_player1 += 1
		goal_event.emit(scoring_player, GameTypes.Player.PLAYER2)
	else:
		score_player2 += 1
		goal_event.emit(scoring_player, GameTypes.Player.PLAYER1)

	score_changed.emit(score_player1, score_player2)
	check_win()

func check_win():
	if score_player1 >= win_score:
		print("PLAYER1 WINS")
		get_tree().paused = true

	if score_player2 >= win_score:
		print("PLAYER2 WINS")
		get_tree().paused = true

func _on_disc_thrown(disc_owner):
	if disc_owner != current_player:
		return
	
	switch_turn()

func reset_positions():
	print("Resetting 	positions...")

func _connect_discs():
	print("connecting to discs")

	for disc in get_tree().get_nodes_in_group("discs"):
		print("connected to discs:", disc)
		disc.disc_thrown.connect(_on_disc_thrown)

func _get_player_name(player):
	match player:
		GameTypes.Player.PLAYER1:
			return "P1"
		GameTypes.Player.PLAYER2:
			return "P2"
