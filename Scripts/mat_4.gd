class_name mat4
extends Node2D

@export var area : Area2D
@export var sprite : Sprite2D
@export var toplanan_mat : PackedScene


var mouse_ustunde_mi := false
static var holding_mat := false


func _ready() -> void:
	area.mouse_entered.connect(on_mouse_entered)
	area.mouse_exited.connect(on_mouse_exited)
	



func _process(delta: float) -> void:
	if mouse_ustunde_mi and Input.is_action_just_pressed("click") and !holding_mat:
		var yeni_mat = toplanan_mat.instantiate()
		get_tree().current_scene.add_child(yeni_mat)
		holding_mat = true


func on_mouse_entered():
	mouse_ustunde_mi = true

func on_mouse_exited():
	mouse_ustunde_mi = false
	
