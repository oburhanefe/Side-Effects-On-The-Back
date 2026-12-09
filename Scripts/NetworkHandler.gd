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
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(show_status)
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
	show_status()

func join() -> void:
	var peer := ENetMultiplayerPeer.new()
	var error := peer.create_client(adress.text, PORT)
	if error != OK:
		status.text = "Could not join to: %s" % error_string(error)
		return
	multiplayer.multiplayer_peer = peer
	if menu:
		menu.hide()
	status.text = "Joining %s ..." % adress.text

func show_status() -> void:
	var role := "Host" if multiplayer.is_server() else "Client"
	var peer_id := multiplayer.get_unique_id()
	if status:
		status.text = "%s, peer %d in the room" % [role, peer_id]


func _on_peer_connected(_id: int) -> void:
	show_status()

func _on_peer_disconnected(_id: int) -> void:
	show_status()

func _on_connection_failed() -> void:
	multiplayer.multiplayer_peer = null
	if menu:
		menu.show()
	if status:
		status.text = "Could not connect to %s" % adress.text
