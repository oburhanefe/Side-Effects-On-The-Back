extends Node2D

@onready var sprite: Sprite2D = $Sprite2D

var veri : ItemData
var elde_tutuluyor := true 

func _process(_delta):
	global_position = get_global_mouse_position()
	if Input.is_action_just_released("click"):
		elde_tutuluyor = false
		queue_free()

func kurulum(gelenveri : ItemData):
	veri = gelenveri
	sprite.texture = veri.toz_sprite
