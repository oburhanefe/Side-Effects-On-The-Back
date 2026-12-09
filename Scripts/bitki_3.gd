class_name Bitki3

extends Node2D

@export var saksi : AnimatedSprite2D
@export var cicek : AnimatedSprite2D
@export var area : Area2D
@export var plant_grow_time : float
@export var toplanan_bitki_scene : PackedScene

var mouse_ustunde_mi = false
var plant = false
static var holding_plant := false

func _ready():
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true)
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false)

func _process(delta):
	if !plant:
		cicek.play("no_plant")
		if plant_grow_time > 0.0:
			plant_grow_time -= delta
			if plant_grow_time <= 0:
				plant = true
				cicek.play("default")
				
	
	if mouse_ustunde_mi and plant and Input.is_action_just_pressed("click") and !holding_plant:
		plant = false
		plant_grow_time = 15.0
		
		var yeni_bitki = toplanan_bitki_scene.instantiate()
		get_tree().current_scene.add_child(yeni_bitki)
		holding_plant = true
	

	if mouse_ustunde_mi and plant:
		scale(cicek,1.75)
		scale(saksi, 1.10)
	if !mouse_ustunde_mi and plant:
		scale(cicek,1.6)
		scale(saksi, 1.0)
		
	
func scale(sprite : Node2D, oran : float):
	var tween = create_tween()
	
	tween.tween_property(sprite, "scale", Vector2(oran,oran), 0.25)
	
	
