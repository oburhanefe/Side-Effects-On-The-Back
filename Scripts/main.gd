extends Node2D

const CHILLY_PILLS = preload("uid://b800lb0qs633i")
const BARFING_SYRUP = preload("uid://c5usvl83kku4s")
const PAINMAKERS = preload("uid://dlmkpqdw5v01u")
const SNEEZE_TABLET = preload("uid://cblqnqujhekd")
const NFAP = preload("uid://bgq272q6uj7nn")
const ENERGY_DRINK = preload("uid://d0ay8u1ft17ks")

const FATIGUE = preload("uid://ba0nwind4aqo2")
const HEADACHE = preload("uid://dbob6ebqdw41s")
const HIGH_FEVER = preload("uid://cl6mxs0und3sn")
const INTERNAL_BLEEDING = preload("uid://c20bii0xkascp")
const NAUSEA = preload("uid://3qusm2mbmbqe")
const RUNNY_NOSE = preload("uid://dxmunxa0i0m2i")


@onready var host: Button = $LobbyUI/Menu/Box/Host

@onready var join: Button = $LobbyUI/Menu/Box/Join

@onready var play: Button = $LobbyUI/Play

@onready var screen = $Screen

@export var hospital: PackedScene
@export var garden: PackedScene
@export var patient_scene: PackedScene


var diseases_to_meds: Dictionary = {
	DiseaseResource.Diseases.HIGH_FEVER : CHILLY_PILLS,
	DiseaseResource.Diseases.NAUSEA : BARFING_SYRUP,
	DiseaseResource.Diseases.HEADACHE : PAINMAKERS,
	DiseaseResource.Diseases.RUNNY_NOSE : SNEEZE_TABLET,
	DiseaseResource.Diseases.INTERNAL_BLEEDING : NFAP,
	DiseaseResource.Diseases.FATIGUE : ENERGY_DRINK,
}
var previous_disease = null
var curr_patient: Patient = null


func _ready() -> void:
	host.pressed.connect(_on_host_pressed)
	join.pressed.connect(_on_join_pressed)
	play.pressed.connect(_on_play_pressed)


func _on_host_pressed() -> void:
	print("Kuruldu")
	NetworkHandler.host()


func _on_join_pressed() -> void:
	print("Joined")
	NetworkHandler.join()

func _on_play_pressed() -> void:
	if multiplayer.get_peers().size() >= 1:
		start_game()

func _on_patient_send() -> void:
	request_new_patient()

func start_game() -> void:
	if !multiplayer.is_server():
		return
	play.hide()
	_load_garden.rpc()
	_spawn_scene(hospital)

@rpc("authority", "call_remote", "reliable")
func _load_garden() -> void:
	_spawn_scene(garden)

func _spawn_scene(scene: PackedScene) -> void:
	if scene == null:
		push_warning("Packed Sahne verilmemiş")
		return

	for child in screen.get_children():
		child.queue_free()
	var instance = scene.instantiate()
	screen.add_child(instance)
	
	#Hasta getirme buttonı burda oluşturuluyor
	var send_btn := screen.get_node_or_null("GetPatients") as Button
	if send_btn == null:
		send_btn = instance.find_child("GetPatients", true, false) as Button
	if send_btn != null and not send_btn.pressed.is_connected(_on_patient_send):
		print("Button")
		send_btn.pressed.connect(_on_patient_send)

func request_new_patient() -> void:
	if GameState.patients_array.size() >= GameState.max_patients:
		print("Max Hasta")
		return
	var keys: Array = diseases_to_meds.keys()
	if keys.is_empty():
		return

	var chosen_disease = keys.pick_random()
	if keys.size() > 1:
		while chosen_disease == previous_disease:
			chosen_disease = keys.pick_random()

	previous_disease = chosen_disease
	var needed_med: Medicines = diseases_to_meds[chosen_disease]
	var patient := patient_scene.instantiate() as Patient
	patient.disease = chosen_disease
	patient.med_r = needed_med
	patient.med = needed_med.given_med
	add_child(patient)
	_set_disease(patient, chosen_disease)
	patient.cure_timer.wait_time = needed_med.cure_time * GameState.time_mult
	GameState.patients_array.append(patient)
	GameState.current_patient = patient
	GameState.PatientAdded.emit(patient)
	GameState.patient_counter += 1
	print("Hasta oluşturuldu")



func _set_disease(patient: Patient, disease: DiseaseResource.Diseases) -> void:
	var disease_t: DiseaseResource
	match disease:
		DiseaseResource.Diseases.HIGH_FEVER:
			disease_t = HIGH_FEVER
		DiseaseResource.Diseases.NAUSEA:
			disease_t = NAUSEA
		DiseaseResource.Diseases.HEADACHE:
			disease_t = HEADACHE
		DiseaseResource.Diseases.RUNNY_NOSE:
			disease_t = RUNNY_NOSE
		DiseaseResource.Diseases.INTERNAL_BLEEDING:
			disease_t = INTERNAL_BLEEDING
		DiseaseResource.Diseases.FATIGUE:
			disease_t = FATIGUE
	patient.disease_r = disease_t
