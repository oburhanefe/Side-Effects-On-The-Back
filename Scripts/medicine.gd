class_name Medicine extends Node2D

@onready var med_sprite: Sprite2D = $MedSprite
@onready var drag_area: Area2D = $DragArea

var med_type: Medicines.Meds
var can_drag: bool = false 
var mouse_pos: Vector2
var draging: Medicine

func _ready() -> void:
	drag_area.mouse_entered.connect(_on_med_picked)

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
