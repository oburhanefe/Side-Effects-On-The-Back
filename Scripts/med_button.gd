extends Button

@export var med_shown: Medicines.Meds
@export var offset: Vector2

const MED: PackedScene = preload("res://Scenes/medicine.tscn")
const CHILLY = preload("uid://dbx34ckep3eay")
const ENERGY = preload("uid://dw16yab7q2h0l")
const NFAP = preload("uid://qo4y0foqdlh3")
const PAINMAKER = preload("uid://blvfssvg7fx6o")
const SNEEZE = preload("uid://readq143i2na")
const BARFING = preload("uid://cnqe6lf0dopq6")

var mouse_pos: Vector2
var inst_med: Medicine
var med_idx: int
func _ready() -> void:
	pressed.connect(_on_med)
	match med_shown:
		Medicines.Meds.CHILLY_PILLS:
			icon = CHILLY
		Medicines.Meds.BARFING_SYRUP:
			icon = BARFING
		Medicines.Meds.PAINMAKERS:
			icon = PAINMAKER
		Medicines.Meds.SNEEZE_TABLET:
			icon = SNEEZE
		Medicines.Meds.NFAP:
			icon = NFAP
		Medicines.Meds.ENERGY_DRINK:
			icon = ENERGY
	
	match med_shown:
		Medicines.Meds.CHILLY_PILLS : med_idx = 0
		Medicines.Meds.BARFING_SYRUP : med_idx = 1
		Medicines.Meds.PAINMAKERS : med_idx = 2
		Medicines.Meds.SNEEZE_TABLET : med_idx = 3
		Medicines.Meds.NFAP : med_idx = 4
		Medicines.Meds.ENERGY_DRINK : med_idx = 5

func _process(_delta: float) -> void:
	mouse_pos = get_viewport().get_mouse_position()
	if is_instance_valid(inst_med):
		disabled = inst_med.draging != null and !inst_med.can_drag
	else:
		disabled = false


func _on_med() -> void:
	print("med_shown: ", med_shown, " | sözlük: ", GameState.med_to_count)
	inst_med = MED.instantiate() as Medicine
	inst_med.med_type = med_shown
	add_child(inst_med)
	inst_med.global_position = get_global_mouse_position() + offset
	inst_med.spawn_pos = self.global_position - Vector2(100, 100)
