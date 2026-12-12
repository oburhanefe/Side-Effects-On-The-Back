class_name toz
extends Node2D

signal birakildi(isiticida : bool)

@onready var sprite : Sprite2D = $Sprite2D
@export var area : Area2D

var veri : ItemData


func _ready() -> void:
	sprite.scale = Vector2(6, 6)
	sprite.position = Vector2(100, -300)


func _process(_delta : float) -> void:
	global_position = get_global_mouse_position()
	if Input.is_action_just_released("click"):
		var hedefte := false
		if area:
			for a in area.get_overlapping_areas():
				if a.is_in_group("ısıt"):
					hedefte = true
		birakildi.emit(hedefte)
		queue_free()


func kurulum(gelenveri : ItemData, grup : String = "") -> void:
	veri = gelenveri
	sprite.texture = veri.öz_sprite
	if area:
		area.add_to_group("mat")
		if grup != "":
			area.add_to_group(grup)
