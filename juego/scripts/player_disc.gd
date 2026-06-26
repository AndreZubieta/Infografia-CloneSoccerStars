extends RigidBody2D

signal disc_thrown(disc_owner: GameTypes.Player)

var dragging = false
var drag_start = Vector2.ZERO

var aiming = false
var aim_start = Vector2.ZERO
var aim_end = Vector2.ZERO

@export var impulse_strength: float = 5.0

@export var red_texture: Texture2D
@export var black_texture: Texture2D

@onready var sprite = $Sprite2D

var disc_owner: GameTypes.Player

func set_disc_owner(player: GameTypes.Player):
	disc_owner = player

	if disc_owner == GameTypes.Player.PLAYER1:
		sprite.texture = red_texture
	elif disc_owner == GameTypes.Player.PLAYER2:
		sprite.texture = black_texture

	add_to_group("discs")

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:
				var mouse_pos = get_global_mouse_position()

				if global_position.distance_to(mouse_pos) < 30:
					aiming = true
					aim_start = mouse_pos

			else:
				if aiming:
					aiming = false

					aim_end = get_global_mouse_position()

					var impulse = aim_start - aim_end
					apply_impulse(impulse * impulse_strength)

					disc_thrown.emit(disc_owner)
					queue_redraw()

func _draw():
	if aiming:
		var start_local = to_local(aim_start)
		var mouse_local = to_local(get_global_mouse_position())
		draw_line(Vector2.ZERO, mouse_local, Color.RED, 3)

func _process(delta):
	if aiming:
		queue_redraw()
