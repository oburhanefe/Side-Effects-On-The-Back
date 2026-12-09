class_name Bitki5

extends Node2D

@export var sprite : AnimatedSprite2D
@export var area : Area2D
@export var plant_grow_time : float

var mouse_ustunde_mi = false
var plant = false

func _ready():
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true)
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false)

func _process(delta):
	if !plant:
		sprite.play("no_plant")
		if plant_grow_time > 0.0:
			plant_grow_time -= delta
			if plant_grow_time <= 0:
				plant = true
				sprite.play("default")
				
	
	if mouse_ustunde_mi and plant and Input.is_action_pressed("click"):
		plant = false
		plant_grow_time = 15.0
	
	print(plant_grow_time)
	print(mouse_ustunde_mi)
	
	if mouse_ustunde_mi and plant:
		sprite.play("hover")
	if !mouse_ustunde_mi and plant:
		sprite.play("default")
		
	
