class_name ChestPanel
extends TextureRect

@export var slot_texture : Texture2D

const PANEL_SIZE := Vector2(444, 400)
const GRID_ORIGIN := Vector2(50, 90)
const COLUMNS := 3
const SLOT_SIZE := Vector2(64, 64)
const SLOT_GAP := 6
const ICON_MARGIN := 4
const CLOSE_SIZE := Vector2(64, 64)

@onready var grid : GridContainer = $Grid
@onready var close_button : Button = $CloseButton

var chest : Chest
var drag_index := -1


func _ready() -> void:
	scale = Vector2.ONE
	expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	stretch_mode = TextureRect.STRETCH_SCALE
	size = PANEL_SIZE

	grid.position = GRID_ORIGIN
	grid.columns = COLUMNS
	grid.add_theme_constant_override("h_separation", SLOT_GAP)
	grid.add_theme_constant_override("v_separation", SLOT_GAP)

	close_button.position = Vector2(PANEL_SIZE.x - CLOSE_SIZE.x - 24, 24)
	close_button.pressed.connect(close)
	hide()



func open(target_chest : Chest) -> void:
	position = (get_viewport_rect().size - size) / 2.0

	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)

	chest = target_chest
	chest.storage_changed.connect(_refresh)
	_refresh()
	show()


func close() -> void:
	drag_index = -1
	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)
	chest = null
	hide()




func _on_slot_down(index : int) -> void:
	drag_index = index


func _process(_delta : float) -> void:
	if drag_index == -1:
		return

	
	if not Input.is_action_pressed("click"):
		drag_index = -1
		return

	
	if not get_global_rect().has_point(get_global_mouse_position()):
		var index := drag_index
		var target := chest
		close()
		if target:
			target.take_out_plant_to_hand(index)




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
		icon.position = Vector2.ONE * ICON_MARGIN
		icon.size = SLOT_SIZE - Vector2.ONE * ICON_MARGIN * 2
		slot.add_child(icon)
		slot.button_down.connect(_on_slot_down.bind(i))
		grid.add_child(slot)

	var empty_count : int = chest.size - chest.stor_plants.size()
	for i in empty_count:
		grid.add_child(_make_slot())


func _make_slot() -> TextureButton:
	var slot := TextureButton.new()
	slot.ignore_texture_size = true
	slot.stretch_mode = TextureButton.STRETCH_SCALE
	slot.texture_normal = slot_texture
	slot.custom_minimum_size = SLOT_SIZE
	return slot
