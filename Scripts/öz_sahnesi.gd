class_name öz
extends Node2D

signal birakildi(bos : bool)

@onready var sprite : Sprite2D = $Sprite2D
@export var area : Area2D

var veri : ItemData


func _ready() -> void:
	sprite.scale = Vector2(6, 6)
	sprite.position = Vector2(100, -300)


func _process(_delta : float) -> void:
	global_position = get_global_mouse_position()
	if Input.is_action_just_released("click"):
		birakildi.emit(not _gecerli_hedefte_mi())
		queue_free()


func _gecerli_hedefte_mi() -> bool:
	for a in area.get_overlapping_areas():
		if a.is_in_group("ısıt") or a.is_in_group("damıt"):
			return true
	return false


func kurulum(gelenveri : ItemData) -> void:
	veri = gelenveri
	sprite.texture = veri.öz_sprite
