extends Node2D

@export var area : Area2D
@export var sprite : AnimatedSprite2D


var is_on := false


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)



func _on_area_entered(area : Area2D):
	if area.is_in_group("plant"):
		is_on = true

func _on_area_exited(area : Area2D):
	if area.is_in_group("plant"):
		is_on = false


func _process(_delta: float) -> void:
	if is_on:
		sprite.play("hover")
	else:
		sprite.play("default")
		
