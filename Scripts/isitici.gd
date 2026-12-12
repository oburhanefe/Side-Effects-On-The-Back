extends Node2D

@export var sprite : Sprite2D
@export var area : Area2D
@export var cooldown : float


var mouse_ustunde_mi := false
var is_on := false
var is_cooking = false
var can_pickable := false

func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true)
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false)


func _process(_delta: float) -> void:
	if is_on and Input.is_action_just_released("click"):
		isitma_cd(cooldown)

	if !is_cooking and can_pickable and is_on and Input.is_action_just_pressed("click"):
		topla()

	if mouse_ustunde_mi:
		hover(sprite)
	else:
		def(sprite)
	

func _on_area_entered(area_entered : Area2D):
	if area_entered.is_in_group("plant"):
		is_on = true
	
func _on_area_exited(area_exited : Area2D):
	if area_exited.is_in_group("plant"):
		is_on = false
		
func hover(sprit : Node2D):
	var tween = create_tween()
	tween.tween_property(sprit, "scale", Vector2(4.160,5.21), 0.25)

func def(sprite : Node2D):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(3.891,4.967), 0.25)
	

	
func isitma_cd(cd : float):
	is_cooking = true
	await get_tree().create_timer(cd).timeout
	is_cooking = false
	can_pickable = true
	
func topla():
	var pismis_sey
