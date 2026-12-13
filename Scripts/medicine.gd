class_name Medicine extends Node2D

@onready var med_sprite: Sprite2D = $MedSprite
@onready var drag_area: Area2D = $DragArea

@export var med_type: Medicines.Meds

const CHILLY = preload("uid://dbx34ckep3eay")
const ENERGY = preload("uid://dw16yab7q2h0l")
const NFAP = preload("uid://qo4y0foqdlh3")
const PAINMAKER = preload("uid://blvfssvg7fx6o")
const SNEEZE = preload("uid://readq143i2na")
const BARFING = preload("uid://cnqe6lf0dopq6")


var can_drag: bool = false 
var mouse_pos: Vector2
var draging: Medicine
var spawn_pos: Vector2
func _ready() -> void:
	spawn_pos = get_global_position()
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
	if can_drag and Input.is_action_pressed("click"):
		var pos_tween := create_tween()
		pos_tween.tween_property(self, "global_position", get_global_mouse_position(), 0.1)
	if Input.is_action_just_released("click") and draging:
		draging = null
		can_drag = false
		var pos_tween := create_tween()
		pos_tween.tween_property(self, "global_position", spawn_pos, 0.1)
		await pos_tween.finished
		self.queue_free()

func _on_med_picked() -> void:
	draging = self
	can_drag = true
