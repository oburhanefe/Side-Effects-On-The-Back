class_name Chest
extends Node2D

signal storage_changed

@export var panel : ChestPanel
@export var area : Area2D
@export var sprite : AnimatedSprite2D
@export var size : int
@export var spawn_offset := Vector2(0, 600)   
@export var item : ItemData:
	set(value):
		item = value
		if item:
			item.node = self

var is_on := false
var count := 0
var stor_plants : Array[Dictionary] = []   # {"data": ItemData, "scene_path": String}
var current_plant : Area2D


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): sprite.play("hover"))
	area.mouse_exited.connect(func(): sprite.play("default"))
	area.input_pickable = true
	area.input_event.connect(_on_area_input)
	
	GameState.ChestSizeIncreased.connect(_on_new_size)


func _on_new_size(new_size: int) -> void:
	size = new_size
	storage_changed.emit()



func _on_area_entered(other : Area2D) -> void:
	if other.is_in_group("plant"):
		is_on = true
		current_plant = other


func _on_area_exited(other : Area2D) -> void:
	if other.is_in_group("plant"):
		is_on = false
		current_plant = null


func _on_area_input(_viewport : Node, event : InputEvent, _shape_idx : int) -> void:
	if is_on:
		return  
	if panel and panel.visible:
		return
	if event is InputEventMouseButton \
			and event.button_index == MOUSE_BUTTON_LEFT \
			and event.pressed:
		if panel:
			panel.open(self)


func _process(_delta: float) -> void:
	if is_on and Input.is_action_just_released("click") and current_plant != null:
		_item_count()




func _item_count() -> void:
	if count >= size:
		return

	var plant_root = current_plant.get_parent()
	if not ("item_data" in plant_root) or plant_root.item_data == null:
		return
	if plant_root.scene_file_path.is_empty():
		push_warning("Bitki sahneden oluşturulmamış, geri getirilemez!")
		return

	stor_plants.append({
		"data" : plant_root.item_data,
		"scene_path" : plant_root.scene_file_path
	})
	count += 1
	current_plant = null
	is_on = false
	plant_root.queue_free()
	storage_changed.emit()




func _spawn_plant(index : int) -> Node:
	if stor_plants.is_empty():
		return null
	if index < 0 or index >= stor_plants.size():
		index = stor_plants.size() - 1

	var entry : Dictionary = stor_plants[index]
	var scene := load(entry["scene_path"]) as PackedScene
	if scene == null:
		push_warning("Sahne yüklenemedi: " + entry["scene_path"])
		return null

	stor_plants.remove_at(index)
	var plant := scene.instantiate()
	plant.item_data = entry["data"]
	get_parent().add_child(plant)
	count -= 1
	storage_changed.emit()
	return plant



func take_out_plant(index : int = -1) -> void:
	var plant := _spawn_plant(index)
	if plant:
		plant.global_position = global_position + spawn_offset



func take_out_plant_to_hand(index : int) -> void:
	var plant := _spawn_plant(index)
	if plant == null:
		return
	plant.global_position = get_global_mouse_position()
	if plant.has_method("start_drag"):
		plant.start_drag()
	
