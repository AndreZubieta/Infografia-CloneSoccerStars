extends Node2D

@onready var player_disc_scene = preload("res://scenes/player_disc.tscn")
@onready var game_manager = $GameManager
@onready var ball = $ball

var centerPosX = 576
var centerPosY = 370

var ball_start_pos: Vector2
var state = GameTypes.MatchState.PLAYING
var resetting = false

var discs = []

var formation_1 = [
	Vector2(centerPosX - 132, centerPosY),
	Vector2(centerPosX - 241, centerPosY),
	Vector2(centerPosX - 314, centerPosY - 118),
	Vector2(centerPosX - 314, centerPosY + 118),
	Vector2(centerPosX - 409, centerPosY)
]

var formation_2 = [
	Vector2(centerPosX + 132, centerPosY),
	Vector2(centerPosX + 241, centerPosY),
	Vector2(centerPosX + 314, centerPosY - 118),
	Vector2(centerPosX + 314, centerPosY + 118),
	Vector2(centerPosX + 409, centerPosY)
]

func spawn_formation(positions: Array, team_name: String):
	for pos in positions:
		var disc = player_disc_scene.instantiate()

		add_child(disc)

		if team_name == "red":
			disc.set_disc_owner(GameTypes.Player.PLAYER1)
		else:
			disc.set_disc_owner(GameTypes.Player.PLAYER2)
		disc.global_position = pos
		discs.append({
			"node": disc,
			"pos": pos
		})

func _ready():
	spawn_formation(formation_1, "red")
	spawn_formation(formation_2, "black")
	game_manager.goal_event.connect(_on_goal_event)
	ball_start_pos = ball.global_position


func reset_positions():

	resetting = true

	# parar física primero
	for d in discs:
		var disc = d["node"]
		disc.linear_velocity = Vector2.ZERO
		disc.angular_velocity = 0
		disc.freeze = true

	ball.linear_velocity = Vector2.ZERO
	ball.angular_velocity = 0
	ball.freeze = true

	await get_tree().process_frame

	# reset posiciones
	for d in discs:
		var disc = d["node"]
		var pos = d["pos"]

		disc.global_position = pos

	ball.global_position = ball_start_pos

	await get_tree().process_frame

	# reactivar
	for d in discs:
		d["node"].freeze = false

	ball.freeze = false

	resetting = false

func _on_goal_event(scoring_player, next_player):
	
	if state != GameTypes.MatchState.PLAYING:
		return

	if resetting:
		return

	resetting = true

	state = GameTypes.MatchState.RESETTING

	await reset_positions()

	game_manager.switch_turn(next_player)

	state = GameTypes.MatchState.PLAYING
	resetting = false