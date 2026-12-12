extends Node2D

@export var sprite : Sprite2D
@export var area : Area2D
@export var cooldown : float
var area_ : Area2D

static var disable := false

var number_rec : String = ""
var valid_comb = {
	"57" = "Chilly_Phills",
	"75" = "Chilly_Phills",
	"111" = "Barfing_Syrup",
	"49" = "Pain_Makers",
	"94" = "Pain_Makers",
	"612" = "Sneeze_Tablet",
	"126" = "Sneeze_Tablet",
	"210" = "NFAP",
	"102" = "NFAP",
	"38" = "Energy_Drink",
	"83" = "Energy_Drink"
}

var mouse_ustunde_mi := false
var is_on := false
var is_cooking = false
var can_pickable := false
var adet : int = 0


func _ready() -> void:
	area.area_entered.connect(_on_area_entered)
	area.area_exited.connect(_on_area_exited)
	area.mouse_entered.connect(func(): mouse_ustunde_mi = true)
	area.mouse_exited.connect(func(): mouse_ustunde_mi = false)


func _process(_delta: float) -> void:
	if is_on and Input.is_action_just_released("click") and is_instance_valid(area_):
		for g in area_.get_groups():
			var ad := str(g)
			if ad.begins_with("col"):
				number_rec += str(int(ad.substr(3)))
				adet += 1
		is_on = false
		area_ = null

	
	if adet >= 2:
		check()

	if !is_cooking and can_pickable and is_on and Input.is_action_just_pressed("click"):
		#topla()
		pass

	if mouse_ustunde_mi:
		hover(sprite)
	else:
		def(sprite)


func _on_area_entered(area_entered : Area2D):
	if area_entered.is_in_group("plant") or area_entered.is_in_group("mat"):
		is_on = true
		area_ = area_entered


func _on_area_exited(area_exited : Area2D):
	if area_exited.is_in_group("plant") or area_exited.is_in_group("mat"):
		is_on = false
		area_ = null


func hover(sprit : Node2D):
	var tween = create_tween()
	tween.tween_property(sprit, "scale", Vector2(4.160,5.21), 0.25)

func def(sprite : Node2D):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(3.891,4.967), 0.25)


func isitma_cd(cd : float):
	is_cooking = true
	await get_tree().create_timer(cd).timeout
	is_cooking = false
	can_pickable = true


func check():
		match number_rec:
			"57":
				print("Chilly")
				
			"75":
				print("Chilly")
			
			"111":
				print("Barf")
				
			"49":
				print("Pain")
				
			"94":
				print("Pain")
				
				
			"612":
				print("Sneeze")
				
			"126":
				print("Sneeze")
				
				
			"210":
				print("NFAP")
				
			"102":
				print("NFAP")
				
				
			"38":
				print("Energy")
				
			"83":
				print("Energy")
			
