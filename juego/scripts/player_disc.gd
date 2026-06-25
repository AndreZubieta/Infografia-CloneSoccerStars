extends RigidBody2D

var dragging = false
var drag_start = Vector2.ZERO



@export var impulse_strength: float = 5.0

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:
				var mouse_pos = get_global_mouse_position()

				if global_position.distance_to(mouse_pos) < 50:
					dragging = true
					drag_start = mouse_pos

			else:
				if dragging:
					dragging = false

					var drag_end = get_global_mouse_position()
					var impulse = drag_start - drag_end

					apply_impulse(impulse * impulse_strength)
