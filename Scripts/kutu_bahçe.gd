extends Node2D

@export var area : Area2D
@export var sprite : AnimatedSprite2D
@export var size : int


var is_on := false
var count := 0
var stor_plants : Array[Resource] = []
var current_plant : Area2D



func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)



func _on_area_entered(area : Area2D):
	if area.is_in_group("plant"):
		is_on = true
		current_plant = area



func _on_area_exited(area : Area2D):
	if area.is_in_group("plant"):
		is_on = false
		current_plant = null


func _process(_delta: float) -> void:
	if is_on:
		sprite.play("hover")
	else:
		sprite.play("default")
		
	if is_on and Input.is_action_just_released("click") and current_plant != null:
		_item_count()






func _item_count():
	if count < size:
		var plant_root = current_plant.get_parent()
		if "item_data" in plant_root and plant_root.item_data != null:
			stor_plants.append(plant_root.item_data)
			count += 1
			print("Sayı: ", count, " | Eklenen Kaynak: ", plant_root.item_data)
			
			current_plant = null
