extends Node

const PORT: int = 7777
const MAX_PLAYERS: int = 2

@onready var status: Label = get_tree().current_scene.get_node_or_null("LobbyUI/Status")
@onready var menu: Control = get_tree().current_scene.get_node_or_null("LobbyUI/Menu")
@onready var adress: LineEdit = get_tree().current_scene.get_node_or_null("LobbyUI/Menu/Box/Adress")
@onready var play_button: Button = get_tree().current_scene.get_node_or_null("LobbyUI/Play")

func _ready() -> void:
	if play_button:
		play_button.hide()
	multiplayer.connection_failed.connect(_on_connection_failed) 



func host() -> void:
	var peer := ENetMultiplayerPeer.new()
	var error := peer.create_server(PORT, MAX_PLAYERS - 1)
	if error != OK:
		status.text = "Could not host: %s" % error_string(error)
		return
	multiplayer.multiplayer_peer = peer
	if menu:
		menu.hide()
		play_button.show()

func join() -> void:
	var peer := ENetMultiplayerPeer.new()
	var error := peer.create_client(adress.text, PORT)
	if error != OK:
		status.text = "Could not join to: %s" % error_string(error)
		return
	multiplayer.multiplayer_peer = peer
	if menu:
		menu.hide()


func _on_connection_failed() -> void:
	multiplayer.multiplayer_peer = null
	if menu:
		menu.show()
	if status:
		status.text = "Could not connect to %s" % adress.text
