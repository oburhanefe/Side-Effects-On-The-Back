class_name ChestPanel
extends TextureRect

@export var slot_texture : Texture2D
@export var slot_size := Vector2(32,32)
@export var icon_margin := 4

@onready var grid: GridContainer = $Grid


var chest : Node2D

func _ready():
	$CloseButton.pressed.connect(close)
	hide()
	
func open(target_chest : Node2D) -> void:
	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)

	chest = target_chest
	if not chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.connect(_refresh)

	_refresh()
	show()
	
func close():
	if chest and chest.storage_changed.is_connected(_refresh):
		chest.storage_changed.disconnect(_refresh)
	chest = null
	hide()
	
func _refresh():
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
		slot.add_child(icon)
		icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, icon_margin)
		slot.pressed.connect(chest.take_out_plant.bind(i))
		grid.add_child(slot)
		
	for i in chest.size - chest.stor_plants.size():
		grid.add_child(_make_slot())
		
		
func _make_slot() -> TextureButton:
	var slot := TextureButton.new()
	slot.texture_normal = slot_texture
	slot.ignore_texture_size = true
	slot.stretch_mode = TextureButton.STRETCH_SCALE
	slot.custom_minimum_size = slot_size
	return slot
	
	
