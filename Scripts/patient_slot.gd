class_name PatientSlot extends Panel


@onready var patient_name: Label = $PatientName
@onready var patient_disease: Label = $PatientDisease


var patient: Patient

var slot_set: bool = false
var curing: bool = false

func _ready() -> void:
	if not patient:
		print("Hasta yok aw")
		return
	patient.cure_timer.timeout.connect(_on_cured)
	patient.StartCure.connect(_on_cure_start)
	patient_name.text = "Patient" + str(GameState.patient_counter)
	patient_disease.text = patient.patient_med[patient.patient_info[patient.disease]]



func _on_cure_start() -> void:
	patient.cure_timer.start()
	patient.curing = true
	curing = true

func _on_cured() -> void:
	patient.curing = false
	curing = false
	for i in GameState.patients_array:
		if i == patient:
			GameState.patients_array.erase(i)
	queue_free()
