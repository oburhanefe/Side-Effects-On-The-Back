extends PanelContainer

signal bought

@onready var icon : TextureRect = %Icon
@onready var name_label : Label = %NameLabel
@onready var desc_label : Label = %DescLabel
@onready var buy_button : Button = %BuyButton


func _ready() -> void:
	buy_button.pressed.connect(func(): bought.emit())


func setup(data : Dictionary) -> void:
	icon.texture = data.get("icon")
	name_label.text = data["name"]
	desc_label.text = data["desc"]
	buy_button.text = "%d$" % data["price"]
