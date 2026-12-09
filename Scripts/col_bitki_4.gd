extends Node2D



func _ready() -> void:
	global_position = get_viewport().get_mouse_position()



func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		global_position = get_global_mouse_position()
		Bitki4.holding_plant = true
	else:
		queue_free()
		Bitki4.holding_plant = false

func _exit_tree() -> void:
	Bitki4.holding_plant = false
