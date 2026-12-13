extends Node

signal PatientAdded(patient)
signal CashUpdated(new_amount)

signal ChestSizeIncreased(new_size: int)

var chilly_pills_count : int = 0
var barfing_syrup_count : int = 0
var pain_maker_count : int = 0
var sneeze_tablet_count : int = 0
var nfap_count : int = 0
var energy_drink_count : int = 0


var cash: int = 0
var cash_mult: float = 1.0
var time_mult: float = 1.0
var garden_time_mult: float = 1.0
var patient_time_in_between: float = 1.0
var patient_send_timer: Timer = Timer.new()

var patients_array: Array[Patient]
var max_patients: int = 10
var patient_counter: int = 0
var current_patient: Patient

var chilly_pills_debuff = 1.75

var barfed = false

var screaming = false
var scream_debuff_added_time: Timer = Timer.new()
var scream_cd_timer: Timer = Timer.new()
var scream_cd = 6.0
var scream_on_cd: bool = false


var garden_chest_size: int = 3

var med_to_count: Dictionary = {
	0: 0, 1: 0, 2: 0, 3: 0, 4: 0, 5: 0
}

func _ready():
	scream_cd_timer.autostart = false
	scream_cd_timer.one_shot = true
	scream_cd_timer.wait_time = scream_cd
	add_child(scream_cd_timer)
	
	scream_cd_timer.timeout.connect(_on_scream_cd_ended)
	scream_debuff_added_time.autostart = false
	scream_debuff_added_time.one_shot = true
	scream_debuff_added_time.wait_time = 5.0
	add_child(scream_debuff_added_time)
	
	patient_send_timer.autostart = false
	patient_send_timer.one_shot = false
	patient_send_timer.wait_time = patient_time_in_between
	add_child(patient_send_timer)

func _process(_delta: float) -> void:
	if screaming and not scream_on_cd:
		_apply_scream()

func _on_scream_cd_ended() -> void:
	scream_on_cd = false


func _apply_scream() -> void:
	var applied := false
	for p in patients_array:
		if p.curing and not p.cure_timer.is_stopped() and not p.disease_r.curr_disease == DiseaseResource.Diseases.HEADACHE:
			p.cure_timer.start(p.cure_timer.time_left + scream_debuff_added_time.wait_time)
			applied = true
	if applied:
		scream_on_cd = true
		scream_cd_timer.start()


func _tween_patient(patient: Patient, pos: Vector2) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(patient, "position", pos, 1.0)
	await tween.finished
	tween.kill()
