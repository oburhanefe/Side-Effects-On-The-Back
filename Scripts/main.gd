extends Node2D

@onready var host: Button = $LobbyUI/Menu/Box/Host

@onready var join: Button = $LobbyUI/Menu/Box/Join

@onready var play: Button = $LobbyUI/Play

@export var hospital: PackedScene
@export var garden: PackedScene
@onready var screen = $Screen

func _ready() -> void:
	host.pressed.connect(_on_host_pressed)
	join.pressed.connect(_on_join_pressed)
	play.pressed.connect(start_game)




func _on_host_pressed() -> void:
	print("Kuruldu")
	NetworkHandler.host()


func _on_join_pressed() -> void:
	print("Joined")
	NetworkHandler.join()

func _on_play_pressed() -> void:
	if !multiplayer.is_server():
		return
	start_game()



func start_game() -> void:
	if !multiplayer.is_server():
		return
	play.hide()
	_load_garden.rpc()
	_spawn_scene(hospital)

@rpc("authority", "call_remote", "reliable")
func _load_garden() -> void:
	_spawn_scene(garden)

func _spawn_scene(scene: PackedScene) -> void:
	if scene == null:
		push_warning("PackedScene is not assigned in the Inspector.")
		return

	for child in screen.get_children():
		child.queue_free()
	screen.add_child(scene.instantiate())
