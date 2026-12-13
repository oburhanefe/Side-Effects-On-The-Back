extends Node2D

@export var area : Area2D
@export var hedef : int = 2

func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	if not Input.is_action_just_pressed("click"):
		return
	print("tıklandı, overlap sayısı: ", area.get_overlapping_areas().size())
	for a in area.get_overlapping_areas():
		print("overlap: ", a, " | parent: ", a.get_parent())
		var kok := a.get_parent()
		if kok is Medicine:
			print("ilaç bulundu, gönderiliyor")
			MedicineTransfer.gonder(hedef, kok.med_type)
			kok.queue_free()
			break
