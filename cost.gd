extends VBoxContainer

var upgrades

func _ready() -> void:
	upgrades = $"../Upgrades".upgrades

func cost(upgrade: String, number: int):
	if upgrades.has(upgrade + str(number + 1)) == true:
		var key = upgrades[upgrade + str(number + 1)]
		#var return_string = ""
		if key[0][0] > 0:
			$justarock.visible = true
			if Global.PLAYER.materialy.count("justarock") < key[0][0]:
				$justarock/Label.text = "[color=red]" + str(key[0][0]) + "[/color]"
			else:
				$justarock/Label.text = str(key[0][0])
			$justarock/Label.text += "/" + str(Global.PLAYER.materialy.count("justarock"))
		if key[0][1] > 0:
			$propulsen.visible = true
			if Global.PLAYER.materialy.count("propulsen") < key[0][1]:
				$propulsen/Label.text = "[color=red]" + str(key[0][1]) + "[/color]"
			else:
				$propulsen/Label.text = str(key[0][1])
			$propulsen/Label.text += "/" + str(Global.PLAYER.materialy.count("propulsen"))
		if key[0][2] > 0:
			$iron.visible = true
			if Global.PLAYER.materialy.count("iron") < key[0][2]:
				$iron/Label.text = "[color=red]" + str(key[0][2]) + "[/color]"
			else:
				$iron/Label.text = str(key[0][2])
			$iron/Label.text += "/" + str(Global.PLAYER.materialy.count("iron"))
		if key[0][3] > 0:
			$titan.visible = true
			if Global.PLAYER.materialy.count("titan") < key[0][3]:
				$titan/Label.text = "[color=red]" + str(key[0][3]) + "[/color]"
			else:
				$titan/Label.text = str(key[0][3])
			$titan/Label.text += "/" + str(Global.PLAYER.materialy.count("titan"))
		if key[0][4] > 0:
			$gold.visible = true
			if Global.PLAYER.materialy.count("gold") < key[0][4]:
				$gold/Label.text = "[color=red]" + str(key[0][4]) + "[/color]"
			else:
				$gold/Label.text = str(key[0][4])
			$gold/Label.text += "/" + str(Global.PLAYER.materialy.count("gold"))
		if key[0][5] > 0:
			$explosit.visible = true
			if Global.PLAYER.materialy.count("explosit") < key[0][5]:
				$explosit/Label.text = "[color=red]" + str(key[0][5]) + "[/color]"
			else:
				$explosit/Label.text = str(key[0][5])
			$explosit/Label.text += "/" + str(Global.PLAYER.materialy.count("explosit"))
		if key[0][6] > 0:
			$chargem.visible = true
			if Global.PLAYER.materialy.count("chargem") < key[0][6]:
				$chargem/Label.text = "[color=red]" + str(key[0][6]) + "[/color]"
			else:
				$chargem/Label.text = str(key[0][6])
			$chargem/Label.text += "/" + str(Global.PLAYER.materialy.count("chargem"))
		
		#return return_string
	#else:
		#return "ALREADY UPGRADED TO MAXIMUM"

func hide_all():
	$justarock.visible = false
	$propulsen.visible = false
	$iron.visible = false
	$titan.visible = false
	$gold.visible = false
	$explosit.visible = false
	$chargem.visible = false
func _on_item_list_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		hide_all()
		cost("MachineGun_ammo_max", Global.PLAYER.stats.machinegun_ammo_max)


func _on_damage_3_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		hide_all()
		cost("MachineGun_damage", Global.PLAYER.stats.machinegun_damage)
