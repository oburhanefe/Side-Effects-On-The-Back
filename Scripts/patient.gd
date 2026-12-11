class_name Patient extends Node2D

@export var disease_r: DiseaseResource
@export var med_r: Medicines



var disease
var med
var owned_slot: PatientSlot

var curing: bool
#Debug için bura
var patient_info: Dictionary = {
	0 : "High Fever",
	1 : "Nausea",
	2 : "Headache",
	3 : "Runny Nose",
	4 : "Internal Bleeding",
	5 : "Fatigue"
}
var patient_med: Dictionary = {
	"High Fever" : "Chilly Pills",
	"Nausea" : "Barfing Syrup",
	"Headache" : "Painmakers",
	"Runny Nose" : "Sneeze Tablet",
	"Internal Bleeding" : "NFAP",
	"Fatigue" : "Energy Drink"
}

@onready var cure_timer: Timer = $CureTimer

func _ready() -> void:
	add_to_group("Patient")
	cure_timer.autostart = false
	cure_timer.one_shot = true
	cure_timer.timeout.connect(_on_cured)



func _on_cure_start() -> void:
	curing = true

func _on_cured() -> void:
	curing = false
	queue_free()
