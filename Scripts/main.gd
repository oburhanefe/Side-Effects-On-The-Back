extends Node2D

@onready var host: Button = $LobbyUI/Menu/Box/Host

@onready var join: Button = $LobbyUI/Menu/Box/Join

@onready var play: Button = $LobbyUI/Play

@onready var screen = $Screen

@export var hospital: PackedScene
@export var garden: PackedScene
@export var patient_scene: PackedScene


var diseases_to_meds: Dictionary = {
	DiseaseResource.Diseases.HIGH_FEVER : Medicines.Meds.CHILLY_PILLS,
	DiseaseResource.Diseases.NAUSEA : Medicines.Meds.BARFING_SYRUP,
	DiseaseResource.Diseases.HEADACHE : Medicines.Meds.PAINMAKERS,
	DiseaseResource.Diseases.RUNNY_NOSE : Medicines.Meds.SNEEZE_TABLET,
	DiseaseResource.Diseases.INTERNAL_BLEEDING : Medicines.Meds.NFAP,
	DiseaseResource.Diseases.FATIGUE : Medicines.Meds.ENERGY_DRINK,
}
var previous_disease = null
var curr_patient: Patient = null


func _ready() -> void:
	host.pressed.connect(_on_host_pressed)
	join.pressed.connect(_on_join_pressed)
	play.pressed.connect(start_game)


func _on_host_pressed() -> void:
	print("Kuruldu")
	NetworkHandler.host()


func _on_join_pressed() -> void:
	print("Joined")
	NetworkHandler.join()

func _on_play_pressed() -> void:
	if !multiplayer.is_server():
		return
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
	if GameState.patients_array.size() == GameState.max_patients:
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
	var needed_med = diseases_to_meds.get(chosen_disease, null)
	_apply_patient(chosen_disease, needed_med)
	GameState.patients_array.append(curr_patient)
	GameState.PatientAdded.emit(curr_patient)
	GameState.patient_counter += 1
	print("Hasta oluşturuldu")

func _apply_patient(disease, needed_med) -> void:
	if curr_patient == null and patient_scene != null:
		curr_patient = patient_scene.instantiate() as Patient
		add_child(curr_patient)
		print("Hasta maine eklendi")
	
	if curr_patient == null:
		push_warning("curr_patient null")
		return
	
	curr_patient.disease = disease
	curr_patient.med = needed_med
