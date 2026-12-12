class_name CashUpgrade extends Upgrade

@onready var buy_button: Button = $BuyButton

func _ready() -> void:
	UpgradeBought.connect(_on_upgrade_bought)
	buy_button.pressed.connect(_on_bought_pressed)

func _process(_delta: float) -> void:
	if sold_out:
		buy_button.text = "Sold out"
	else:
		buy_button.text = "BUY " + str(cost) + ":(" + str(GameState.cash_mult) + ")"

func _on_upgrade_bought(bought_upgrade: Upgrade) -> void:
	if bought_upgrade == self:
		GameState.cash_mult += 0.2
		@warning_ignore("integer_division", "narrowing_conversion")
		cost += cost * 0.1

func _on_bought_pressed() -> void:
	buy_upgrade()
