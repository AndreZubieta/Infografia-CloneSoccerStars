extends Node2D

@onready var player_disc_scene = preload("res://scenes/player_disc.tscn")

var centerPosX = 576
var centerPosY = 370

var formation_1 = [
	Vector2(708, 370),
	Vector2(817, 370),
	Vector2(890, 252),
	Vector2(890, 488),
	Vector2(985, 370)
]


func spawn_formation(positions: Array):
	for pos in positions:
		var disc = player_disc_scene.instantiate()
		add_child(disc)
		disc.global_position = pos

func _ready():
	print("READY")
	print(player_disc_scene)
	spawn_formation(formation_1)
