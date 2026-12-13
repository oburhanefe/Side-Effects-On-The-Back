class_name ShopPanelGarden
extends PanelContainer

@export var cash_upgrade : Upgrade
@export var capacity_upgrade : Upgrade
@export var time_upgrade : Upgrade

@onready var cash_button : Button = %CashButton
@onready var capacity_button : Button = %CapacityButton
@onready var time_button : Button = %TimeButton
@onready var close_button : Button = %CloseButton


func _ready() -> void:
	cash_button.pressed.connect(_buy.bind(cash_upgrade))
	capacity_button.pressed.connect(_buy.bind(capacity_upgrade))
	time_button.pressed.connect(_buy.bind(time_upgrade))
	close_button.pressed.connect(close)
	GameState.CashUpdated.connect(func(_c): _refresh())
	hide()


func _unhandled_input(event : InputEvent) -> void:
	if event.is_action_pressed("toggle_shop"):
		if visible:
			close()
		else:
			open()


func open() -> void:
	_refresh()
	show()
	


func close() -> void:
	hide()


func _buy(u : Upgrade) -> void:
	if u:
		u.buy_upgrade()
	_refresh()


func _refresh() -> void:
	_set_button(cash_button, "Kazanç", cash_upgrade)
	_set_button(capacity_button, "Kapasite", capacity_upgrade)
	_set_button(time_button, "Süre", time_upgrade)


func _set_button(btn : Button, label : String, u : Upgrade) -> void:
	if u == null:
		btn.text = label
		btn.disabled = true
	elif u.sold_out:
		btn.text = "%s (MAX)" % label
		btn.disabled = true
	else:
		btn.text = "%s  %d$  (%d/%d)" % [label, u.cost, u.current_lvl, u.max_bought]
		btn.disabled = GameState.cash < u.cost
