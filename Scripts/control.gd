class_name ChestPanel
extends TextureRect

@export var slot_texture : Texture2D
@export var panel_size := Vector2(444, 400)   # ekranda kaç piksel olsun
@export var grid_origin := Vector2(40, 70)    # Grid'in panel içindeki sol üst konumu
@export var columns := 5
@export var slot_size := Vector2(48, 48)
@export var slot_gap := 6
@export var icon_margin := 6

@onready var grid : GridContainer = $Grid

var chest : Chest


func _ready() -> void:
	set_anchors_preset(Control.PRESET_TOP_LEFT)
	scale = Vector2.ONE
	expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stretch_mode = TextureRect.STRETCH_SCALE
	size = panel_size

	grid.position = grid_origin
	grid.columns = columns
	grid.add_theme_constant_override("h_separation", slot_gap)
	grid.add_theme_constant_override("v_separation", slot_gap)

	$CloseButton.position = Vector2(panel_size.x - 40, 8)
	$CloseButton.pressed.connect(close)
	hide()
	
	print("panel size: ", size, " | scale: ", scale, " | texture: ", texture)
	print("grid pos: ", grid.position, " | columns: ", grid.columns, " | grid size: ", grid.size)
	print("chest.size: ", chest.size if chest else "chest yok")

func open(target_chest : Chest) -> void:
	position = (get_viewport_rect().size - size) / 2.0

	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)

	chest = target_chest
	chest.storage_changed.connect(_refresh)
	_refresh()
	show()


func close() -> void:
	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)
	chest = null
	hide()


func _refresh() -> void:
	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()

	if chest == null:
		return

	for i in chest.stor_plants.size():
		var slot := _make_slot()
		var icon := TextureRect.new()
		icon.texture = chest.stor_plants[i]["data"].icon
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		icon.position = Vector2.ONE * icon_margin
		icon.size = slot_size - Vector2.ONE * icon_margin * 2
		slot.add_child(icon)
		slot.pressed.connect(chest.take_out_plant.bind(i))
		grid.add_child(slot)

	var empty_count : int = chest.size - chest.stor_plants.size()
	for i in empty_count:
		grid.add_child(_make_slot())


func _make_slot() -> TextureButton:
	var slot := TextureButton.new()
	slot.texture_normal = slot_texture
	slot.ignore_texture_size = true
	slot.stretch_mode = TextureButton.STRETCH_SCALE
	slot.custom_minimum_size = slot_size
	return slot
