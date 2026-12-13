extends Button

@export var med_shown: Medicines.Meds
@export var offset: Vector2

const MED: PackedScene = preload("res://Scenes/medicine.tscn")

var mouse_pos: Vector2
var inst_med: Medicine
func _ready() -> void:
	pressed.connect(_on_med)

func _process(_delta: float) -> void:
	mouse_pos = get_viewport().get_mouse_position()
	if is_instance_valid(inst_med):
		disabled = inst_med.draging != null and !inst_med.can_drag
	else:
		disabled = false


func _on_med() -> void:
	inst_med = MED.instantiate() as Medicine
	inst_med.med_type = med_shown
	add_child(inst_med)
	inst_med.global_position = get_global_mouse_position() + offset
