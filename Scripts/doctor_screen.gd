extends Node2D

const MEDICINE_SCENE = preload("res://Scenes/medicine.tscn")

@export var slot_scene: PackedScene
@export var oyuncu_no : int = 2
@export var spawn_noktasi : Marker2D


@onready var patients_screen_button: Button = $CanvasLayer/Patients
@onready var hf_container: HFlowContainer = $CanvasLayer/HFLowContainer


var med_number
var inst_slot
var patients_screen_open: bool
func _ready() -> void:
	hf_container.visible = false
	patients_screen_button.pressed.connect(_on_patients_screen_opned)
	GameState.PatientAdded.connect(_on_new_patient)
	GameState.CashUpdated.connect(_on_cash_changed)
	print("ALICI hazır, oyuncu_no: ", oyuncu_no)
	MedicineTransfer.ilaç_geldi.connect(on_ilaç_geldi)




func _on_patients_screen_opned() -> void:
	if patients_screen_open:
		hf_container.hide()
		patients_screen_open = !patients_screen_open
	else:
		hf_container.show()
		patients_screen_open = !patients_screen_open

func _on_new_patient(patient: Patient) -> void:
	inst_slot = slot_scene.instantiate()
	inst_slot.patient = patient
	hf_container.add_child(inst_slot)
	patient._apply_side_effect(GameState.current_patient.med_r.given_med)


func _on_cash_changed(new_amount) -> void:
	pass



func on_ilaç_geldi(hedef : int, med_type : int):
	print("ALICI sinyal aldı | hedef: ", hedef, " | benim no: ", oyuncu_no)
	if hedef != oyuncu_no:
		return
	print(med_type)
	med_number = med_type
	count()
	#_spawn(med_type)
	


func _spawn(tip : int) -> void:
	var med := MEDICINE_SCENE.instantiate() as Medicine
	med.med_type = tip                 
	add_child(med)
	med.global_position = spawn_noktasi.global_position + Vector2(randf_range(-300, 300), 0)
	print("medicine spawned")

func count():
	match med_number:
		0:
			GameState.chilly_pills_count += 1
			print("c")
		1:
			GameState.barfing_syrup_count += 1
			print("c")
		2:
			GameState.pain_maker_count += 1
			print("c")
		3:
			GameState.sneeze_tablet_count += 1
			print("c")
		4:
			GameState.nfap_count += 1
			print("c")
		5:
			GameState.energy_drink_count += 1
			print("c")
		
