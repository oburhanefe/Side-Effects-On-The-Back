extends Node

signal ilaç_geldi(hedef : int, med_type : int)


func gonder(hedef : int, med_type : int) -> void:
	print("GÖNDER çağrıldı: ", hedef, " ", med_type)
	ilac_al.rpc(hedef, med_type)


@rpc("any_peer", "call_remote", "reliable")
func ilac_al(hedef : int, med_type : int) -> void:
	print("RPC geldi: ", hedef, " ", med_type)
	ilaç_geldi.emit(hedef, med_type)
