@abstract
class_name Upgrade extends Node2D

@export var upgrade_name: String
@export_multiline var description: String
@export var icon: Texture2D

signal UpgradeBought(bought_upgrade)

@export var cost: int
@export var max_bought: int

var current_lvl: int = 0
var sold_out: bool


func buy_upgrade() -> bool:
	if current_lvl == max_bought:
		sold_out = true
	if GameState.cash >= cost and not sold_out:
		GameState.cash -= cost
		GameState.CashUpdated.emit(GameState.cash)
		current_lvl += 1
		UpgradeBought.emit(self)
		return true
	return false
