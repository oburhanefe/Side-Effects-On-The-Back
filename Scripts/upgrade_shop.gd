class_name UpgradePanel
extends TextureRect

const ROW_SCENE = preload("res://Scenes/upgrade_row.tscn")

@onready var list : VBoxContainer = %List
@onready var close_button : Button = $CloseButton

# her upgrade: {"name", "desc", "icon", "price"}
var upgrades : Array[Dictionary] = []


func _ready() -> void:
	close_button.pressed.connect(close)
	hide()


func open() -> void:
	_refresh()
	show()


func close() -> void:
	hide()


func _refresh() -> void:
	for c in list.get_children():
		c.queue_free()
	for i in upgrades.size():
		var row := ROW_SCENE.instantiate()
		list.add_child(row)
		row.setup(upgrades[i])
		row.bought.connect(_on_bought.bind(i))


func _on_bought(index : int) -> void:
	print("satın alındı: ", upgrades[index]["name"])
