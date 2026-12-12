class_name Chest
extends Node2D

signal storage_changed

@export var panel : ChestPanel
@export var area : Area2D
@export var sprite : AnimatedSprite2D
@export var size : int = 10
@export var spawn_offset := Vector2(0, 60)
@export var item : ItemData:
	set(value):
		item = value
		if item:
			item.node = self
		if is_node_ready():
			pass
			#_update_icon()

var is_on := false
var count := 0
var stor_plants : Array[Dictionary] = []   # {"data": ItemData, "scene_path": String}
var current_plant : Area2D


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(on_mouse_enter)
	area.mouse_exited.connect(on_mouse_exit)
	area.input_pickable = true
	area.input_event.connect(_on_area_input)
	#_update_icon()

#
#func _update_icon() -> void:
	#if item:
		#$Sprite2D.texture = item.icon



func on_mouse_enter():
	sprite.play("hover")
	
func on_mouse_exit():
	sprite.play("default")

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
	#print("tıklandı | is_on: ", is_on, " | panel: ", panel, " | panel.visible: ", panel.visible if panel else "-")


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
	print("Sayı: ", count, " / ", size)



func take_out_plant(index : int = -1) -> void:
	if stor_plants.is_empty():
		return
	if index < 0 or index >= stor_plants.size():
		index = stor_plants.size() - 1

	var entry : Dictionary = stor_plants[index]
	var scene := load(entry["scene_path"]) as PackedScene
	if scene == null:
		push_warning("Sahne yüklenemedi: " + entry["scene_path"])
		return

	stor_plants.remove_at(index)
	var plant := scene.instantiate()
	plant.item_data = entry["data"]
	get_parent().add_child(plant)
	plant.global_position = global_position + spawn_offset
	count -= 1
	storage_changed.emit()
	
	
