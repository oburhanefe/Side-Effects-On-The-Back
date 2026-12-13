extends Node2D

const MEDICINE_SCENE = preload("res://Scenes/medicine.tscn")

const ISIM_TO_MED := {
	"Chilly_Phills": Medicines.Meds.CHILLY_PILLS,
	"Barfing_Syrup": Medicines.Meds.BARFING_SYRUP,
	"Pain_Makers": Medicines.Meds.PAINMAKERS,
	"Sneeze_Tablet": Medicines.Meds.SNEEZE_TABLET,
	"NFAP": Medicines.Meds.NFAP,
	"Energy_Drink": Medicines.Meds.ENERGY_DRINK,
}

@export var sprite : Sprite2D
@export var area : Area2D
@export var cooldown : float
var area_ : Area2D

static var disable := false

var number_rec : String = ""
var valid_comb = {
	"57" = "Chilly_Phills",
	"75" = "Chilly_Phills",
	"111" = "Barfing_Syrup",
	"49" = "Pain_Makers",
	"94" = "Pain_Makers",
	"612" = "Sneeze_Tablet",
	"126" = "Sneeze_Tablet",
	"210" = "NFAP",
	"102" = "NFAP",
	"38" = "Energy_Drink",
	"83" = "Energy_Drink"
}

var mouse_ustunde_mi := false
var is_on := false
var is_cooking = false
var can_pickable := false
var adet : int = 0


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true)
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false)


func _process(_delta: float) -> void:
	if is_on and Input.is_action_just_released("click") and is_instance_valid(area_):
		for g in area_.get_groups():
			var ad := str(g)
			if ad.begins_with("col"):
				number_rec += str(int(ad.substr(3)))
				adet += 1
		is_on = false
		area_ = null

	
	if adet >= 2:
		if valid_comb.has(number_rec):
			check()
		else:
			return
		number_rec = ""
		adet = 0
		

	if !is_cooking and can_pickable and is_on and Input.is_action_just_pressed("click"):
		#topla()
		pass

	if mouse_ustunde_mi:
		hover(sprite)
	else:
		def(sprite)


func _on_area_entered(area_entered : Area2D):
	if area_entered.is_in_group("plant") or area_entered.is_in_group("mat"):
		is_on = true
		area_ = area_entered


func _on_area_exited(area_exited : Area2D):
	if area_exited.is_in_group("plant") or area_exited.is_in_group("mat"):
		is_on = false
		area_ = null


func hover(sprit : Node2D):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(5.05,6.400), 0.25)

func def(sprite : Node2D):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(4.8,6.128), 0.25)


func isitma_cd(cd : float):
	is_cooking = true
	await get_tree().create_timer(cd).timeout
	is_cooking = false
	can_pickable = true


func check():
	var isim : String = valid_comb[number_rec]
	spawn_medicine(isim)
	
func spawn_medicine(isim : String):
	if not ISIM_TO_MED.has(isim):
		push_warning("bilinmeyen ilaç")
		return
	var med := MEDICINE_SCENE.instantiate() as Medicine
	med.med_type =ISIM_TO_MED[isim]
	get_parent().add_child(med)
	med.global_position = global_position + Vector2(0, 600)
	med.scale = Vector2(10,10)
	
