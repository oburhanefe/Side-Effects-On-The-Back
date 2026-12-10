class_name Patient extends Node2D

@export var disease_r: DiseaseResource
@export var med_r: Medicines

@onready var disease_text: Label = $Disease
@onready var med_text: Label = $Med

var disease
var med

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
	cure_timer.autostart = false
	cure_timer.one_shot = true
	cure_timer.wait_time = med_r.cure_time

func _process(_delta: float) -> void:
	disease_text.text = patient_info[disease]
	med_text.text = patient_med[patient_info[disease]]
