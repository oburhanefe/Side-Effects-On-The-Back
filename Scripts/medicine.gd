class_name Medicine extends Node2D

@onready var med_sprite: Sprite2D = $MedSprite
@onready var drag_area: Area2D = $DragArea

@export var med_type: Medicines.Meds

const BARFING = preload("uid://cnqe6lf0dopq6")
const CHILLY = preload("uid://dbx34ckep3eay")
const ENERGY = preload("uid://dw16yab7q2h0l")
const NFAP = preload("uid://qo4y0foqdlh3")
const PAINMAKER = preload("uid://blvfssvg7fx6o")
const SNEEZE = preload("uid://readq143i2na")

var can_drag: bool = false 
var mouse_pos: Vector2
var draging: Medicine

func _ready() -> void:
	add_to_group("Medicine")
	drag_area.mouse_entered.connect(_on_med_picked)
	med_sprite.scale = Vector2(0.5, 0.5)
	med_sprite.rotation = 275.0
	match med_type:
		Medicines.Meds.CHILLY_PILLS:
			med_sprite.texture = CHILLY
			med_sprite.scale = Vector2(Vector2(0.15, 0.15))
			med_sprite.rotation = 0.0
		Medicines.Meds.BARFING_SYRUP:
			med_sprite.texture = BARFING
		Medicines.Meds.PAINMAKERS:
			med_sprite.texture = PAINMAKER
		Medicines.Meds.SNEEZE_TABLET:
			med_sprite.texture = SNEEZE
		Medicines.Meds.NFAP:
			med_sprite.texture = NFAP
		Medicines.Meds.ENERGY_DRINK:
			med_sprite.texture = ENERGY

func _process(_delta: float) -> void:
	mouse_pos = get_viewport().get_mouse_position()
	if can_drag and Input.is_action_pressed("click"):
		var pos_tween: Tween = create_tween()
		pos_tween.tween_property(self, "position", mouse_pos, 0.1)
	
	if Input.is_action_just_released("click"):
		draging = null
		can_drag = false

func _on_med_picked() -> void:
	draging = self
	can_drag = true
