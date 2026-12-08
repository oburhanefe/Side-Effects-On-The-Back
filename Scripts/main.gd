extends Node2D

@onready var host: Button = $LobbyUI/Menu/Box/Host

@onready var join: Button = $LobbyUI/Menu/Box/Join


func _ready() -> void:
	host.pressed.connect(_on_host_pressed)
	join.pressed.connect(_on_join_pressed)


func _on_host_pressed() -> void:
	print("Kuruldu")
	NetworkHandler.host()




func _on_join_pressed() -> void:
	print("Joined")
	NetworkHandler.join()
