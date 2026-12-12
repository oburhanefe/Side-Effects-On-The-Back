extends Node2D

@export var slot_scene: PackedScene

@onready var patients_screen_button: Button = $CanvasLayer/Patients
@onready var get_patients_button: Button = $CanvasLayer/GetPatients
@onready var hf_container: HFlowContainer = $CanvasLayer/HFLowContainer
@onready var cash_text: Label = $CanvasLayer/Cash

var inst_slot
var patients_screen_open: bool
func _ready() -> void:
	hf_container.visible = false
	patients_screen_button.pressed.connect(_on_patients_screen_opned)
	GameState.PatientAdded.connect(_on_new_patient)
	GameState.CashUpdated.connect(_on_cash_changed)



func _on_patients_screen_opned() -> void:
	if patients_screen_open:
		get_patients_button.show()
		hf_container.hide()
		patients_screen_open = !patients_screen_open
	else:
		get_patients_button.hide()
		hf_container.show()
		patients_screen_open = !patients_screen_open

func _on_new_patient(patient: Patient) -> void:
	inst_slot = slot_scene.instantiate()
	inst_slot.patient = patient
	hf_container.add_child(inst_slot)
	patient._apply_side_effect(GameState.current_patient.med_r.given_med)


func _on_cash_changed(new_amount) -> void:
	cash_text.text = "Cash:" + str(new_amount)
