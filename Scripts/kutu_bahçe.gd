extends Node2D

@export var area : Area2D
@export var sprite : AnimatedSprite2D
@export var size : int


var is_on := false
var count := 0
var stor_plants = []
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
		var temp = get_group_name(current_plant)
		if temp != "":
			stor_plants.append(temp)
			count += 1
			print("Sayı: ", count, " | Eklenen: ", temp)
			




func get_group_name(area : Area2D) -> String:
	for group in area.get_groups():
		var g_name = str(group)
		if g_name.begins_with("col"):
			return g_name
	return ""
	
