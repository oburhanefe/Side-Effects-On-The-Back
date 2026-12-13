extends Node2D

@export var area : Area2D
@export var sprite : AnimatedSprite2D

var eski_konum : Vector2
var mouse_ustunde_mi := false
var clicks : int = 1
var buyutme : Vector2

func _ready() -> void:
	eski_konum = get_global_position()
	area.mouse_entered.connect(_on_mouse_entered)
	area.mouse_exited.connect(_on_mouse_exited)



func _process(delta: float) -> void:
	if mouse_ustunde_mi and Input.is_action_just_pressed("click"):
		if clicks == 1:
			sprite.global_position = Vector2(960,540)
			sprite.play("sayfa1")
		if clicks == 2:
			sprite.play("sayfa2")
		if clicks == 3:
			sprite.play("sayfa3")
		if clicks == 4:
			sprite.play("sayfa4")
		if clicks == 5:
			sprite.play("kapak")
			sprite.global_position = eski_konum
			clicks = 0
		clicks += 1


func _on_mouse_entered():
	mouse_ustunde_mi = true
func _on_mouse_exited():
	mouse_ustunde_mi = false
