extends Node2D

@export var area : Area2D
@export var hedef : int = 2

func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	if not Input.is_action_just_pressed("click"):
		return
	for a in area.get_overlapping_areas():
		var kok := a.get_parent()
		if kok is Medicine:
			MedicineTransfer.gonder(hedef, kok.med_type)
			kok.queue_free()
			break
	
