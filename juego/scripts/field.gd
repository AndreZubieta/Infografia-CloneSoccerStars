extends Node2D

@onready var goal_left_area: Area2D = $GoalLeft/Area2D
@onready var goal_right_area: Area2D = $GoalRight/Area2D

func _ready():
	print("activo")
	goal_left_area.body_entered.connect(_on_goal_left_body_entered)
	goal_right_area.body_entered.connect(_on_goal_right_body_entered)

func _on_goal_left_body_entered(body):
	if body.is_in_group("ball"):
		print("GOOOOL IZQUIERDA")

func _on_goal_right_body_entered(body):
	if body.is_in_group("ball"):
		print("GOOOOL DERECHA")
