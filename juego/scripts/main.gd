extends Node2D

@onready var player_disc_scene = preload("res://scenes/player_disc.tscn")

var centerPosX = 576
var centerPosY = 370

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

func _ready():
	spawn_formation(formation_1, "red")
	spawn_formation(formation_2, "black")
