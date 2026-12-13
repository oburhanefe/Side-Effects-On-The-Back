class_name ChestUpgrade extends Upgrade

@onready var buy_button: Button = $BuyButton
@onready var hover_area: Area2D = $HoverArea
@onready var upgrade_icon: Sprite2D = $UpgradeIcon

var hovering: bool = false

var tween: Tween

func _ready() -> void:
	hover_area.mouse_entered.connect(_on_hover)
	hover_area.mouse_exited.connect(_on_unhover)
	UpgradeBought.connect(_on_chest_size_bougth)
	buy_button.pressed.connect(_on_bought_pressed)
	print(GameState.garden_chest_size)

func _process(_delta: float) -> void:
	if hovering:
		buy_button.mouse_filter = Control.MouseFilter.MOUSE_FILTER_STOP
	else:
		buy_button.mouse_filter = Control.MouseFilter.MOUSE_FILTER_IGNORE

func _on_chest_size_bougth(bought_upgrade: Upgrade) -> void:
	if bought_upgrade == self:
		GameState.garden_chest_size += 1
		GameState.ChestSizeIncreased.emit(GameState.garden_chest_size)
		@warning_ignore("integer_division", "narrowing_conversion")
		cost += cost * 0.15

func _on_bought_pressed() -> void:
	buy_upgrade()
	print(GameState.garden_chest_size)

func _tween_scale(scale_to: Vector2) -> void:
	if tween and tween.is_valid():
		tween.kill()
	tween = create_tween()
	tween.tween_property(upgrade_icon, "scale", scale_to, 0.2)

func _on_hover() -> void:
	_tween_scale(Vector2(1.8, 1.8))
	hovering = true


func _on_unhover() -> void:
	_tween_scale(Vector2(1.5, 1.5))
	hovering = false
