class_name TimeUpgrade extends Upgrade

@onready var buy_button: Button = $BuyButton

func _ready() -> void:
	UpgradeBought.connect(_on_capacity_bought)
	buy_button.pressed.connect(_on_bought_pressed)



func _process(_delta: float) -> void:
	if sold_out:
		buy_button.text = "Sold out"
	else:
		buy_button.text = "BUY " + str(cost) + ":(%" + str(1 - GameState.time_mult) + " reduction)"

func _on_capacity_bought(bought_upgrade: Upgrade) -> void:
	if bought_upgrade == self:
		GameState.time_mult -= 0.05
		@warning_ignore("integer_division", "narrowing_conversion")
		cost += cost * 0.2

func _on_bought_pressed() -> void:
	buy_upgrade()
