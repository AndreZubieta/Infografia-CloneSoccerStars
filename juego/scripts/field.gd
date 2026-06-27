extends Node2D

signal goal_scored(player_name: String)

const PLAYER1 := "PLAYER1"
const PLAYER2 := "PLAYER2"

@onready var goal_left_area: Area2D = $GoalLeft/Area2D
@onready var goal_right_area: Area2D = $GoalRight/Area2D


func _ready():
	goal_left_area.body_entered.connect(_on_goal_left_body_entered)
	goal_right_area.body_entered.connect(_on_goal_right_body_entered)

func _on_goal_left_body_entered(body):
	if body.is_in_group("ball"):
		goal_scored.emit(PLAYER2)


func _on_goal_right_body_entered(body):
	if body.is_in_group("ball"):
		goal_scored.emit(PLAYER1)
