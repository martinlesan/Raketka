extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ColorRect/HBoxContainer/Inventory/TextureRect/Label.text = str($"../..".materialy.count("justarock"))
	$ColorRect/HBoxContainer/Inventory/TextureRect2/Label.text = str($"../..".materialy.count("propulsen"))
	$ColorRect/HBoxContainer/Inventory/TextureRect3/Label.text = str($"../..".materialy.count("iron"))
	$ColorRect/HBoxContainer/Inventory/TextureRect4/Label.text = str($"../..".materialy.count("titan"))
	$ColorRect/HBoxContainer/Inventory/TextureRect5/Label.text = str($"../..".materialy.count("gold"))
	$ColorRect/HBoxContainer/Inventory/TextureRect6/Label.text = str($"../..".materialy.count("explosit"))
	$ColorRect/HBoxContainer/Inventory/TextureRect7/Label.text = str($"../..".materialy.count("chargem"))

func hide_all():
	$ColorRect/HBoxContainer/Inventory.visible= false
	$ColorRect/HBoxContainer/Upgrades.visible= false
	$ColorRect/HBoxContainer/Weapons.visible = false
	
func _on_button_inv_pressed() -> void:
	hide_all()
	$ColorRect/HBoxContainer/Inventory.visible= true


func _on_button_upg_pressed() -> void:
	hide_all()
	$ColorRect/HBoxContainer/Upgrades.visible= true


func _on_button_2_pressed() -> void:
	hide_all()
	$ColorRect/HBoxContainer/Weapons.visible = true
