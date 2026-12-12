extends Button


const MED: PackedScene = preload("res://Scenes/medicine.tscn")

var mouse_pos: Vector2

func _ready() -> void:
	pressed.connect(_on_med)

func _process(_delta: float) -> void:
	mouse_pos = get_viewport().get_mouse_position()


func _on_med() -> void:
	var inst_med := MED.instantiate()
	add_child(inst_med)
	inst_med.position = mouse_pos
