extends Weapon

var rocket_path = preload("res://rocket.tscn")
var can_shoot = true
var rockets: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if Input.is_action_pressed("Shoot") && extended == true && $AnimationPlayer.is_playing() == false:
		#if can_shoot == true:
			#shoot()
			#can_shoot = false
			#$Timer.start()
			
	if Input.is_action_just_pressed("Weapon2"):
		pass
		#var new_rocket = rocket_path.instantiate()
		#$Prava.add_child(new_rocket)
		#new_rocket.scale = Vector2(15.8, 15.8)
		#new_rocket.position = Vector2(130, -100)
		#print(new_rocket.get_index())
		#new_rocket = rocket_path.instantiate()
		#$Prava.add_child(new_rocket)
		#new_rocket.scale = Vector2(15.8, 15.8)
		#new_rocket.position = Vector2(130, 100)
		#print(new_rocket.get_index())
		#new_rocket = rocket_path.instantiate()
		#$Leva.add_child(new_rocket)
		#new_rocket.scale = Vector2(15.8, 15.8)
		#new_rocket.position = Vector2(130, -100)
		#print(new_rocket.get_index())
		#new_rocket = rocket_path.instantiate()
		#$Leva.add_child(new_rocket)
		#new_rocket.scale = Vector2(15.8, 15.8)
		#new_rocket.position = Vector2(130, 100)
		#print(new_rocket.get_index())
		
func shoot():
	if extended == true && $AnimationPlayer.is_playing() == false && can_shoot == true:
		var rocket
		var raketomet
		rockets = $Leva.get_child_count() + $Prava.get_child_count()
		print(rockets)
		if $Prava.get_child_count() > 0:
			rocket = $Prava.get_child(0)
			raketomet = $Prava
		elif $Leva.get_child_count() > 0:
			rocket = $Leva.get_child(0)
			raketomet = $Leva
			
		
		if rocket != null:
			if rocket.get_node("Rocket") != null:
				rocket.get_node("Rocket").starting_speed = Global.PLAYER.velocity
				rocket.get_node("Rocket").launch()
				rocket.get_node("Rocket").global_pos = rocket.get_node("Rocket").global_position
				rocket.get_node("Rocket").global_rot = rocket.get_node("Rocket").global_rotation
				#remove_child($Prava/Rocket)
				raketomet.remove_child(rocket)
				get_tree().get_root().get_node("game").add_child(rocket)
				rocket.scale = Vector2(1, 1)
				rocket.get_node("Rocket").global_position = rocket.get_node("Rocket").global_pos
				rocket.get_node("Rocket").global_rotation = rocket.get_node("Rocket").global_rot
				
		can_shoot = false
		$Timer.start()
		
		if $"../HUD/Rockets" != null:
			if $Leva.has_node("Rocket"):
				$"../HUD/Rockets/Rocket3".modulate = Color(1, 1, 1)
			else:
				$"../HUD/Rockets/Rocket3".modulate = Color(0.5, 0.5, 0.5)
			if $Leva.has_node("Rocket2"):
				$"../HUD/Rockets/Rocket4".modulate = Color(1, 1, 1)
			else:
				$"../HUD/Rockets/Rocket4".modulate = Color(0.5, 0.5, 0.5)
			if $Prava.has_node("Rocket"):
				$"../HUD/Rockets/Rocket1".modulate = Color(1, 1, 1)
			else:
				$"../HUD/Rockets/Rocket1".modulate = Color(0.5, 0.5, 0.5)
			if $Prava.has_node("Rocket2"):
				$"../HUD/Rockets/Rocket2".modulate = Color(1, 1, 1)
			else:
				$"../HUD/Rockets/Rocket2".modulate = Color(0.5, 0.5, 0.5)
			
			if $Prava.has_node("Rocket"):
				$"../HUD/Rockets/Rocket_selector".position.x = 957
			elif $Prava.has_node("Rocket2"):
				$"../HUD/Rockets/Rocket_selector".position.x = 997
			elif $Leva.has_node("Rocket"):
				$"../HUD/Rockets/Rocket_selector".position.x = 917
			elif $Leva.has_node("Rocket2"):
				$"../HUD/Rockets/Rocket_selector".position.x = 877
			if $Leva.get_child_count() + $Prava.get_child_count() > 0:
				$"../HUD/Rockets/Rocket_selector".visible = true
			else:
				$"../HUD/Rockets/Rocket_selector".visible = false
	#HODNĚ ŠTĚSTÍ
	# Děkuji
	# Nikdy neříkej hop před skokem
	
	#var rocket = $Rocket.get_node("Rocket")
	#var rocket_parent = $Rocket
	
	#remove_child(rocket_parent)
	#get_tree().root.add_child(rocket_parent)


func _on_timer_timeout() -> void:
	can_shoot = true
