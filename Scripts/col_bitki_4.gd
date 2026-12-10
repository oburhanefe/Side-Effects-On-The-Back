class_name col4

extends Node2D

@export var item_data : ItemData
@export var amount := 1

func _ready() -> void:
	global_position = get_viewport().get_mouse_position()



func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		global_position = get_global_mouse_position()
		Bitki4.holding_plant = true
	else:
		set_process(false)
		await get_tree().process_frame
		queue_free()
		Bitki.holding_plant = false

func _exit_tree() -> void:
	Bitki4.holding_plant = false
