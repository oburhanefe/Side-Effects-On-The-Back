extends Node

signal PatientAdded(patient)

var patients_array: Array[Patient]
var max_patients: int = 10
var patient_counter: int = 0
var current_patient: Patient

var chilly_pills_debuff = 1.75
var barfed = false
var screaming = false
var scream_debuff_added_time: Timer = Timer.new()
var scream_cd = 6.0

func _ready():
	scream_debuff_added_time.autostart = false
	scream_debuff_added_time.one_shot = true
	scream_debuff_added_time.wait_time = 5.0
