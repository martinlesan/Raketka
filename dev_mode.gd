extends Node


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Vsechny_suroviny"):
		for i in range(100):
			Global.PLAYER.materialy.append("justarock")
			Global.PLAYER.materialy.append("propulsen")
			Global.PLAYER.materialy.append("iron")
			Global.PLAYER.materialy.append("titan")
			Global.PLAYER.materialy.append("gold")
			Global.PLAYER.materialy.append("explosit")
			Global.PLAYER.materialy.append("chargem")
