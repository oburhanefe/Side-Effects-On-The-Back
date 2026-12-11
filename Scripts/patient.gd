class_name Patient extends Node2D

@export var disease_r: DiseaseResource
@export var med_r: Medicines

#@onready var man: Node2D = $Man
#@onready var woman: Node2D = $Woman

var previous_sprites: Array[Sprite2D]

var disease
var med
var man_woman_node: Node2D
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
	_random_patient()
	_apply_side_effect(GameState.current_patient.med_r.given_med)


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		for i in man_woman_node.get_children():
			for j in i.get_children():
				if j.visible:
					j.visible = false
		_random_patient()
		print("new")
	
	if GameState.screaming:
		for i in GameState.patients_array:
			await get_tree().create_timer(GameState.scream_cd).timeout
			if i != self:
				i.cure_timer.start(i.cure_timer.time_left + GameState.scream_debuff_added_time.wait_time)
func _on_cure_start() -> void:
	curing = true

func _on_cured() -> void:
	curing = false
	queue_free()

func _random_patient() -> void:
	man_woman_node = get_child((randi() % 2) + 1)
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
			pass
		Medicines.Meds.ENERGY_DRINK:
			pass
