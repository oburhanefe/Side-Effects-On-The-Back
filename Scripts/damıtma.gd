class_name damitma
extends Node2D

const OZ_SAHNESI = preload("res://Scenes/öz_sahnesi.tscn")

@export var area : Area2D
@export var sprite : Sprite2D
@export var cd : float = 2.0
@export var ünlem : Sprite2D

var is_on := false
var is_damiting := false
var can_pickable := false
var mouse_ustunde_mi := false

var aktif_mat : Area2D = null
var saklanan_veri : ItemData = null   # damıtıcıda bekleyen öz
var saklanan_grup := ""
var tutulan_veri : ItemData = null    # elde taşınan öz
var tutulan_grup := ""
var hover_tween : Tween


func _ready() -> void:
	ünlem.hide()
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true; _set_hover(true))
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false; _set_hover(false))


func _process(_delta : float) -> void:

	if is_on and not is_damiting and not can_pickable and saklanan_veri == null \
			and Input.is_action_just_released("click") and is_instance_valid(aktif_mat):
		var kok := aktif_mat.get_parent()
		if "item_data" in kok and kok.item_data != null:
			saklanan_veri = kok.item_data
			saklanan_grup = _col_grubu_bul(aktif_mat)
			kok.queue_free()
			aktif_mat = null
			is_on = false
			start_damiting(cd)
			


	if can_pickable and mouse_ustunde_mi and Input.is_action_just_pressed("click") \
			and saklanan_veri != null:
		tutulan_veri = saklanan_veri
		tutulan_grup = saklanan_grup
		saklanan_veri = null
		saklanan_grup = ""
		can_pickable = false
		create_oz(tutulan_veri, tutulan_grup)
		ünlem.hide()


func start_damiting(cooldown : float) -> void:
	is_damiting = true
	await get_tree().create_timer(cooldown).timeout
	if not is_inside_tree():
		return
	is_damiting = false
	can_pickable = true
	ünlem.show()


func _col_grubu_bul(a : Area2D) -> String:
	for g in a.get_groups():
		if str(g).begins_with("col"):
			return str(g)
	return ""


func create_oz(veri : ItemData, grup : String) -> void:
	var yeni := OZ_SAHNESI.instantiate()
	get_parent().add_child(yeni)
	yeni.global_position = get_global_mouse_position()
	yeni.kurulum(veri, grup)
	yeni.birakildi.connect(_on_oz_birakildi)


func _on_oz_birakildi(isiticida : bool) -> void:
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
	if other.is_in_group("mat"):
		is_on = true
		aktif_mat = other


func _on_area_exited(other : Area2D) -> void:
	if other.is_in_group("mat") and other == aktif_mat:
		is_on = false
		aktif_mat = null


func _set_hover(on : bool) -> void:
	if hover_tween:
		hover_tween.kill()
	hover_tween = create_tween()
	var hedef := Vector2(6.2, 7.7) if on else Vector2(6, 7.553)
	hover_tween.tween_property(sprite, "scale", hedef, 0.25)
