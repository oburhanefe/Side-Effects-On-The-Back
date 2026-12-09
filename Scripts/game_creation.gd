extends Node2D

@export var hospital: PackedScene
@export var garden: PackedScene
@onready var screen = $Screen

func start_game() -> void:
	if multiplayer.is_server():
		screen.add_child(hospital.instantiate())
	else:
		screen.add_child(garden.instantiate())
