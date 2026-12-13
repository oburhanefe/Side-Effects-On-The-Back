class_name Patient extends Node2D

signal StartCure()

@export var disease_r: DiseaseResource
@export var med_r: Medicines



var previous_sprites: Array[Sprite2D]

var disease
var med
var man_woman_node: Node2D
var curing: bool
var can_boom: bool = false
var hovering_med: Medicine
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
@onready var boom: AnimatedSprite2D = $Boom
@onready var patient_area: Area2D = $PatientArea

func _ready() -> void:
	add_to_group("Patient")
	cure_timer.autostart = false
	cure_timer.one_shot = true
	cure_timer.timeout.connect(_on_cured)
	
	patient_area.area_entered.connect(_on_med_given)
	_random_patient()

func _process(_delta: float) -> void:
	print(round(cure_timer.time_left))

func _on_cured() -> void:
	curing = false
	if disease_r.curr_disease == DiseaseResource.Diseases.HEADACHE:
		GameState.screaming = false
	GameState.cash += round(med_r.cost * GameState.cash_mult)
	GameState.CashUpdated.emit(GameState.cash)
	queue_free()
	GameState.patient_send_timer.start()

func _random_patient() -> void:
	man_woman_node = get_child((randi() % 2) + 1)
	for i in man_woman_node.get_children():
			for j in i.get_children():
					j.visible = false
	for i in man_woman_node.get_children():
		var selected_sprite := i.get_child(randi() % 4)
		while selected_sprite in previous_sprites:
			selected_sprite = i.get_child(randi() % 4)
		selected_sprite.visible = true
		previous_sprites.append(selected_sprite)
		if previous_sprites.size() >= 5:
			previous_sprites.clear()

func _apply_side_effect(chosen_med: Medicines.Meds) -> void:
	match chosen_med:
		Medicines.Meds.CHILLY_PILLS:
			cure_timer.wait_time += cure_timer.wait_time * GameState.chilly_pills_debuff
		Medicines.Meds.BARFING_SYRUP:
			GameState.barfed = true
		Medicines.Meds.PAINMAKERS:
			GameState.screaming = true
		Medicines.Meds.SNEEZE_TABLET:
			pass
		Medicines.Meds.NFAP:
			can_boom= true
		Medicines.Meds.ENERGY_DRINK:
			pass

func _on_med_given(area: Area2D) -> void:
	if area.owner.is_in_group("Medicine"):
		var dropped_med: Medicine = area.owner
		if dropped_med.med_type == med_r.given_med:
			dropped_med.queue_free()
			await GameState._tween_patient(self, Vector2(920, 350))
			GameState.current_patient.get_child(1).visible = false
			GameState.current_patient.get_child(2).visible = false
			cure_timer.start()
			print("Cure Started")
