extends Panel


@onready var patient_name: Label = $PatientName
@onready var patient_disease: Label = $PatientDisease

var patient: Patient

var slot_set: bool = false

func _process(_delta: float) -> void:
	if not slot_set:
		patient_name.text = "Patient" + str(GameState.patient_counter)
		patient_disease.text = patient.patient_med[patient.patient_info[patient.disease]]
		slot_set = true
