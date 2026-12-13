class_name havan
extends Node2D

const TOZ_SAHNESI = preload("res://Scenes/bitki_toz.tscn")

@export var area : Area2D
@export var sprite : Sprite2D
@export var time : float = 1.0
@export var ünlem : Sprite2D

var is_plant_on := false
var is_grinding := false
var can_pickable := false
var mouse_ustunde_mi := false

var aktif_bitki : Area2D = null
var saklanan_veri : ItemData = null   # havanda bekleyen toz
var saklanan_grup := ""
var tutulan_veri : ItemData = null    # elde taşınan toz
var tutulan_grup := ""
var hover_tween : Tween


func _ready() -> void:
	ünlem.hide()
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true; _set_hover(true))
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false; _set_hover(false))


func _process(_delta : float) -> void:
	if is_plant_on and not is_grinding and not can_pickable and saklanan_veri == null \
			and Input.is_action_just_released("click") and is_instance_valid(aktif_bitki):
		var kok := aktif_bitki.get_parent()
		if "item_data" in kok and kok.item_data != null:
			saklanan_veri = kok.item_data
			saklanan_grup = _col_grubu_bul(aktif_bitki)
			kok.queue_free()
			aktif_bitki = null
			is_plant_on = false
			ogutmeyi_baslat()


	if can_pickable and mouse_ustunde_mi and Input.is_action_just_pressed("click") \
			and saklanan_veri != null:
		tutulan_veri = saklanan_veri
		tutulan_grup = saklanan_grup
		saklanan_veri = null
		saklanan_grup = ""
		can_pickable = false
		toz_uret(tutulan_veri, tutulan_grup)


func ogutmeyi_baslat() -> void:
	is_grinding = true
	await get_tree().create_timer(time).timeout
	if not is_inside_tree():
		return
	is_grinding = false
	can_pickable = true
	ünlem.show()


func _col_grubu_bul(a : Area2D) -> String:
	for g in a.get_groups():
		if str(g).begins_with("col"):
			return str(g)
	return ""


func toz_uret(veri : ItemData, grup : String) -> void:
	var yeni := TOZ_SAHNESI.instantiate()
	get_parent().add_child(yeni)
	yeni.global_position = get_global_mouse_position()
	yeni.kurulum(veri, grup)
	yeni.birakildi.connect(_on_toz_birakildi)
	ünlem.hide()


func _on_toz_birakildi(isiticida : bool) -> void:
	if isiticida:
		tutulan_veri = null          
		tutulan_grup = ""
	else:
		saklanan_veri = tutulan_veri 
		saklanan_grup = tutulan_grup
		tutulan_veri = null
		tutulan_grup = ""
		can_pickable = true
		ünlem.show()


func _on_area_entered(other : Area2D) -> void:
	if other.is_in_group("plant"):
		is_plant_on = true
		aktif_bitki = other


func _on_area_exited(other : Area2D) -> void:
	if other.is_in_group("plant") and other == aktif_bitki:
		is_plant_on = false
		aktif_bitki = null


func _set_hover(on : bool) -> void:
	if hover_tween:
		hover_tween.kill()
	hover_tween = create_tween()
	var hedef := Vector2(5.35, 6.5) if on else Vector2(5.1, 6.104)
	hover_tween.tween_property(sprite, "scale", hedef, 0.25)
