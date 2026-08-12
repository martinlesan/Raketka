extends HBoxContainer

var upgrades = {"Max_speed1" : [[1, 3, 1, 0, 0, 0, 0], 0.6],
				"Max_speed2" : [[1, 3, 1, 0, 0, 0, 0], 0.8,],
				"Max_speed3" : [[1, 3, 1, 0, 0, 0, 0], 1.0,],
				
				
				"Acceleration1" : [[0, 3, 1, 0, 0, 0, 0], 600.0,],
				"Acceleration2" : [[0, 5, 4, 0, 0, 0, 0], 800.0,],
				"Acceleration3" : [[0, 18, 8, 4, 0, 0, 0], 1000.0,],
				"Acceleration4" : [[0, 20, 4, 10, 0, 5, 0], 1300.0,],
				"Acceleration5" : [[0, 20, 0, 15, 0, 10, 2], 1500.0,],
				
				"MachineGun_ammo_max1" : [[1, 3, 1, 0, 0, 0, 0], 20,],
				"MachineGun_ammo_max2" : [[1, 0, 0, 0, 0, 0, 0], 30,],
				"MachineGun_ammo_max3" : [[1, 0, 0, 0, 0, 0, 0], 40,],
				"MachineGun_ammo_max4" : [[1, 0, 0, 0, 0, 0, 0], 50,],
				
				"MachineGun_damage1" : [[1, 0, 0, 0, 0, 0, 0], 2],
				"MachineGun_damage2" : [[1, 0, 0, 0, 0, 0, 0], 3],
				"MachineGun_damage3" : [[1, 0, 0, 0, 0, 0, 0], 4],
				"MachineGun_damage4" : [[1, 0, 0, 0, 0, 0, 0], 5],
				
				}
				
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"../../../../zkouska".text = str(Global.PLAYER.acceleration)
	
func upgrade(upgrade: String, number: int):
	if upgrades.has(upgrade + str(number + 1)) == true:
		print("has")
		var key = upgrades[upgrade + str(number + 1)]
		if Global.PLAYER.materialy.count("justarock") >= key[0][0] \
		&& Global.PLAYER.materialy.count("propulsen") >= key[0][1] \
		&& Global.PLAYER.materialy.count("iron") >= key[0][2] \
		&& Global.PLAYER.materialy.count("titan") >= key[0][3] \
		&& Global.PLAYER.materialy.count("gold") >= key[0][4] \
		&& Global.PLAYER.materialy.count("explosit") >= key[0][5] \
		&& Global.PLAYER.materialy.count("chargem") >= key[0][6]:
			for i in range(key[0][0]):
				Global.PLAYER.materialy.erase("justarock")
			for i in range(key[0][1]):
				Global.PLAYER.materialy.erase("propulsen")
			for i in range(key[0][2]):
				Global.PLAYER.materialy.erase("iron")
			for i in range(key[0][3]):
				Global.PLAYER.materialy.erase("titan")
			for i in range(key[0][4]):
				Global.PLAYER.materialy.erase("gold")
			for i in range(key[0][5]):
				Global.PLAYER.materialy.erase("explosit")
			for i in range(key[0][6]):
				Global.PLAYER.materialy.erase("chargem")
			
			if upgrade.contains("MachineGun"):
				Global.PLAYER.get_node("MachineGun").set(upgrade.trim_prefix("MachineGun_").to_lower(), key[1])
				print(Global.PLAYER.get_node("MachineGun").ammo_max)
			elif upgrade.contains("RocketLauncher"):
				Global.PLAYER.get_node("RocketLauncher").set(upgrade.to_lower().trim_prefix("RocketLauncher_"), key[1])
			elif upgrade.contains("Minigun"):
				Global.PLAYER.get_node("Minigun").set(upgrade.to_lower().trim_prefix("Minigun_"), key[1])
			else:
				Global.PLAYER.set(upgrade.to_lower(), key[1])
			
			
			Global.PLAYER.stats.set(upgrade.to_lower(), number + 1)
			update_ui()
			return true
func cost(upgrade: String, number: int):
	if upgrades.has(upgrade + str(number + 1)) == true:
		print("has")
		var key = upgrades[upgrade + str(number + 1)]
		var return_string = ""
		if key[0][0] > 0:
			return_string += "justarock: " + str(key[0][0]) + " "
		if key[0][1] > 0:
			return_string += "propulsen: " + str(key[0][1]) + " "
		if key[0][2] > 0:
			return_string += "iron: " + str(key[0][2]) + " "
		if key[0][3] > 0:
			return_string += "titan: " + str(key[0][3]) + " "
		if key[0][4] > 0:
			return_string += "gold: " + str(key[0][4]) + " "
		if key[0][5] > 0:
			return_string += "explosit: " + str(key[0][5]) + " "
		if key[0][6] > 0:
			return_string += "chargem: " + str(key[0][6]) + " "
		
		return return_string
	else:
		return "ALREADY UPGRADED TO MAXIMUM"
func update_ui():
	$VBoxContainer2/Label1.text = str(Global.PLAYER.stats.max_speed)
	$VBoxContainer2/Label2.text = str(Global.PLAYER.stats.acceleration)
	
func _on_button_pressed() -> void:
	upgrade("Max_speed", Global.PLAYER.stats.max_speed)
	
func _on_button_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$Free/Cost.text = "Cost: " + cost("Max_speed", Global.PLAYER.stats.max_speed)

func _on_button_2_pressed() -> void:
	upgrade("Acceleration", Global.PLAYER.stats.acceleration)

func _on_button_2_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$Free/Cost.text = "Cost: " + cost("Acceleration", Global.PLAYER.stats.acceleration)


func _on_item_list_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if upgrade("MachineGun_ammo_max", Global.PLAYER.stats.machinegun_ammo_max):
			$"../Weapons/Node2D/MachineGun/ammo3".set_item_disabled(Global.PLAYER.stats.machinegun_ammo_max - 1, false)
		


func _on_damage_3_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if upgrade("MachineGun_damage", Global.PLAYER.stats.machinegun_damage):
			$"../Weapons/Node2D/MachineGun/damage3".set_item_disabled(Global.PLAYER.stats.machinegun_damage - 1, false)
