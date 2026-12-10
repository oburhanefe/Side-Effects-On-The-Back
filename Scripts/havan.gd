extends Node2D

const TOZ_SAHNESI = preload("res://Scenes/bitki_toz.tscn")

@export var area : Area2D
@export var sprite : AnimatedSprite2D
@export var time : float = 1.0 

var is_plant_on := false
var is_grinding := false 
static var can_pickable := false



var aktif_bitki : Area2D = null 
var saklanan_veri : ItemData = null


func _ready() -> void:
	area.area_entered.connect(_on_area_entered) 
	area.area_exited.connect(_on_area_exited) 

func _process(delta: float) -> void:

	if is_plant_on and Input.is_action_just_released("click") and not is_grinding and not can_pickable:
		if aktif_bitki != null:
			var bitki_koku = aktif_bitki.get_parent()
			saklanan_veri = bitki_koku.item_data 
			bitki_koku.queue_free()
			aktif_bitki = null
			is_plant_on = false
			ogutmeyi_baslat()
		

	if can_pickable and Input.is_action_just_pressed("click"):
		if saklanan_veri != null:
			toz_uret(saklanan_veri)
			saklanan_veri = null
			can_pickable = false
			

func ogutmeyi_baslat() -> void:
	is_grinding = true
	await get_tree().create_timer(time).timeout
	is_grinding = false
	can_pickable = true


func _on_area_entered(giren_alan : Area2D):
	if giren_alan.is_in_group("plant"):
		is_plant_on = true
		aktif_bitki = giren_alan 

		
func _on_area_exited(cikan_alan : Area2D):
	if cikan_alan.is_in_group("plant") and cikan_alan == aktif_bitki:
		is_plant_on = false
		aktif_bitki = null

func toz_uret(bitki_verisi : ItemData):
	var yeni_toz = TOZ_SAHNESI.instantiate()
	yeni_toz.global_position = get_global_mouse_position()
	get_parent().add_child(yeni_toz)
	yeni_toz.kurulum(bitki_verisi)
