extends Control

enum weapon {MachineGun, Minigun, RocketLauncher}
var current_weapon = weapon.MachineGun
var minula_weapon
var budouci_weapon
var position_to: Vector2
var scroll_complete = true

func _ready() -> void:
	print(weapon.keys()[current_weapon])
	
func _process(delta: float) -> void:
	#$Node2D.position = $Node2D.position.move_toward(position_to, 1300 * delta)
	#$Node2D/MachineGun.modulate.a = lerp($Node2D/MachineGun.modulate.a, 0.0, 0.1)
	#for child in $Node2D/MachineGun.get_children():
	pass
func scroll():
	$AnimationPlayer.play("Fadeout")
	await $AnimationPlayer.animation_finished
	#$Node2D/MachineGun/Line2D2.modulate.a = 0
	#$Node2D/MachineGun/Line2D2.visible = false
	#$Node2D/MachineGun/Line2D2.points = []
	#await get_tree().create_timer(0.05).timeout
	var delta
	while $Node2D.position != position_to: #|| budouci_weapon.modulate.a < 0.998:
		delta = get_process_delta_time()
		$Node2D.position = $Node2D.position.move_toward(position_to, 1300 * delta)
		
		minula_weapon.modulate.a = lerp(minula_weapon.modulate.a, 0.0, 0.1)
		budouci_weapon.modulate.a = lerp(budouci_weapon.modulate.a, 1.0, 0.1)
		#$Node2D/MachineGun/Line2D2.queue_redraw()
		print(lerp(budouci_weapon.modulate.a, 0.0, 0.1))
		await get_tree().process_frame
	$AnimationPlayer.play(weapon.keys()[current_weapon])
	
func _on_button_up_pressed() -> void:
	#minula_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
	if current_weapon > 0:
		minula_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
		current_weapon -= 1
		position_to.y += 370
		budouci_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
		scroll()
	
func _on_button_down_pressed() -> void:
	#minula_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
	if current_weapon < weapon.size() - 1:
		minula_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
		current_weapon += 1
		position_to.y -= 370
		budouci_weapon = $Node2D.get_node(weapon.keys()[current_weapon])
		scroll()
