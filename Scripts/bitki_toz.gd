class_name toz

extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@export var area: Area2D

static var deployed_empty := false

var veri : ItemData
var elde_tutuluyor := true 

func _ready():
	area.area_entered.connect(_on_area_entered)
	sprite.scale = Vector2(6,6)
	sprite.position = Vector2(100, -300)

func _process(_delta):
	global_position = get_global_mouse_position()
	if Input.is_action_just_released("click"):
		elde_tutuluyor = false
		queue_free()
		

func kurulum(gelenveri : ItemData):
	veri = gelenveri
	sprite.texture = veri.toz_sprite


func _on_area_entered(area : Area2D):
	if not area.is_in_group("ısıt") or not area.is_in_group("damıt"):
		deployed_empty = true
