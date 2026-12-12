class_name ItemData
extends Resource

@export var item_name : String = ""
@export var icon = Texture2D
@export var stackable := false
@export var max_stack : int = 1
@export var plant_sprite : Texture2D
@export var toz_sprite : Texture2D
@export var öz_sprite : Texture2D

var node = null



func activating():
	pass
	
func de_activating():
	pass
