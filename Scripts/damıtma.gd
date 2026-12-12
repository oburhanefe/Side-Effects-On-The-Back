extends Node2D

const OZ_SAHNESI = preload("res://Scenes/öz_sahnesi.tscn")

@export var area : Area2D
@export var sprite : Sprite2D
@export var cd : float = 2.0

var is_on := false
var is_damiting := false
var can_pickable := false
var mouse_ustunde_mi := false

var aktif_mat : Area2D = null
var saklanan_veri : ItemData = null
var last_oz : ItemData = null
var hover_tween : Tween


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true; _set_hover(true))
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false; _set_hover(false))


func _process(_delta : float) -> void:
	# malzemeyi damıtıcıya bırak
	if is_on and not is_damiting and not can_pickable \
			and Input.is_action_just_released("click") and aktif_mat != null:
		var mat_koku := aktif_mat.get_parent()
		saklanan_veri = mat_koku.item_data
		mat_koku.queue_free()
		aktif_mat = null
		is_on = false
		start_damiting(cd)

	# özü eline al
	if can_pickable and mouse_ustunde_mi and Input.is_action_just_pressed("click"):
		var veri := saklanan_veri if saklanan_veri != null else last_oz
		if veri != null:
			create_oz(veri)
			saklanan_veri = null
			can_pickable = false


func start_damiting(cooldown : float) -> void:
	is_damiting = true
	await get_tree().create_timer(cooldown).timeout
	if not is_inside_tree():
		return
	is_damiting = false
	can_pickable = true


func create_oz(oz_verisi : ItemData) -> void:
	var yeni_oz := OZ_SAHNESI.instantiate()
	get_parent().add_child(yeni_oz)
	yeni_oz.global_position = get_global_mouse_position()
	yeni_oz.kurulum(oz_verisi)
	yeni_oz.birakildi.connect(_on_oz_birakildi)
	last_oz = oz_verisi


func _on_oz_birakildi(bos : bool) -> void:
	
	if bos and last_oz != null:
		can_pickable = true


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
	var hedef := Vector2(4.1, 5.05) if on else Vector2(3.857, 4.709)
	hover_tween.tween_property(sprite, "scale", hedef, 0.25)
