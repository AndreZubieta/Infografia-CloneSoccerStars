extends RigidBody2D

var dragging = false
var drag_start = Vector2.ZERO

var aiming = false
var aim_start = Vector2.ZERO
var aim_end = Vector2.ZERO

@export var impulse_strength: float = 5.0

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:
				var mouse_pos = get_global_mouse_position()

				if global_position.distance_to(mouse_pos) < 50:
					aiming = true
					aim_start = mouse_pos

			else:
				if aiming:
					aiming = false

					aim_end = get_global_mouse_position()

					var impulse = aim_start - aim_end
					apply_impulse(impulse * impulse_strength)

func _draw():
	if aiming:
		var start_local = to_local(aim_start)
		var mouse_local = to_local(get_global_mouse_position())
		draw_line(Vector2.ZERO, mouse_local, Color.RED, 1)

func _process(delta):
	if aiming:
		queue_redraw()