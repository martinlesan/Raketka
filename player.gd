extends  CharacterBody2D

#@onready var PLAYER = $"."
@onready var particels = $CPUParticles2D
@export var speed := 2000.0
@onready var hp_max = 100
@onready var hp_min = 0
@onready var hp = hp_max
@onready var mining = false
var current_weapon: Weapon
var current_sec_weapon: Weapon
var current_asteroid: Node2D
var kameny = 0
var can_move: bool = true
@onready var fuel = 1000.0
@onready var force = Vector2.ZERO
@export var acceleration := 2000.0
@export var friction := 60.0
var materialy = []
var boom = preload("res://boom.tscn")
var gold = preload("res://Sprites/Materialy/gold_texture.tres")
var iron = preload("res://Sprites/Materialy/iron_texture.tres")
var titan = preload("res://Sprites/Materialy/titan_texture.tres")
var chargem = preload("res://Sprites/Materialy/chargem_texture.tres")
var explosit = preload("res://Sprites/Materialy/explosit_texture.tres")
var justarock = preload("res://Sprites/Materialy/justarock_texture.tres")
var propulsen = preload("res://Sprites/Materialy/propulsen_texture.tres")
signal weapon_changed(current_weapon)
signal weapon_draw(current_weapon)
signal secondary_weapon_draw(current_sec_weapon)
var bettery = 100
var stats = Stats.new()
var max_speed = 0.5
var consumption = 1.0

var cursor_texture
var cursor_texture2
func _ready():
	Global.PLAYER = self
	current_weapon = $MachineGun
	current_sec_weapon = $RocketLauncher
	cursor_texture = preload("res://Sprites/kurzor1j.png")
	cursor_texture2 = preload("res://Sprites/kurzor2j.png")
	Input.set_custom_mouse_cursor(cursor_texture, Input.CURSOR_ARROW, Vector2(11, 11))
	Input.set_custom_mouse_cursor(cursor_texture2, Input.CURSOR_POINTING_HAND, Vector2(11, 11))
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	$MachineGun.ammo = 10
	$MachineGun.ammo_max = 10
	#$HUD/ItemList.remove_item(0)
	#$HUD/ItemList.add_icon_item()

func _process(delta):
	if Input.is_action_pressed("Shoot"):
		Input.set_custom_mouse_cursor(cursor_texture2, Input.CURSOR_POINTING_HAND, Vector2(11, 11))
	else:
		Input.set_custom_mouse_cursor(cursor_texture, Input.CURSOR_ARROW, Vector2(11, 11))
	if Input.is_action_just_pressed("Weapon1"):
		current_weapon = $MachineGun
		weapon_changed.emit(current_weapon)
	if Input.is_action_just_pressed("Weapon2"):
		#current_weapon = $RocketLauncher
		#weapon_changed.emit(current_weapon)
		current_sec_weapon = $RocketLauncher
		current_sec_weapon.draw_weapon()
		secondary_weapon_draw.emit(current_sec_weapon)
	if Input.is_action_just_pressed("Weapon3"):
		current_weapon = $Minigun
		weapon_changed.emit(current_weapon)
	if current_asteroid == null:
		can_move = true
		
	#print(Global.KURZOR.get_current_animation())

	if Input.is_action_pressed("Shoot") && $HUD/Inventory.visible == false:
		current_weapon.shoot()
		
		if current_weapon.ammo > 0 && current_weapon.extended == true && not (Global.KURZOR.get_current_animation() == "Reloading"):
			Global.KURZOR.play("Shoot")
		elif not (Global.KURZOR.get_current_animation() == "Reloading") && current_weapon.extended == true:
			current_weapon.no_ammo()
			
	if Input.is_action_just_pressed("Reload"):
		current_weapon.reload()
		Global.KURZOR.play("Reloading")
	
	if Input.is_action_pressed("Shoot_secondary"):
		current_sec_weapon.shoot()
	
	if Input.is_action_just_pressed("Inventory"):
		if $HUD/Inventory.visible == false:
			$HUD/Inventory.visible = true
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			$HUD/Inventory.visible = false
			Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	$HUD/Label.text = str(kameny)
	
	if Input.is_action_just_pressed("Zoom_in"):
		$Camera2D.zoom.x += 0.1
		$Camera2D.zoom.y += 0.1
	if Input.is_action_just_pressed("Zoom_out"):
		$Camera2D.zoom.x -= 0.1
		$Camera2D.zoom.y -= 0.1
	
	if Input.is_action_just_pressed("Draw"):
		current_weapon.draw_weapon()
		weapon_draw.emit(current_weapon)
			
	if Input.is_action_just_pressed("Mining"):
		_mining()
		
	if mining == true:
		$AnimationPlayer.play("Mining")

	#hp -= 0.1
	# tlumení rychlosti
	# natočení k myši
	rotation = (get_global_mouse_position() - global_position).angle()

	# směrové vektory
	var forward = Vector2.RIGHT.rotated(rotation)
	var right = forward.rotated(deg_to_rad(90))
	force = Vector2.ZERO
	if can_move:
		if Input.is_action_pressed("Forward") && mining == false:
			force += forward * 3
			particels.emitting = true
			speed = 2000 * max_speed
		else:
			particels.emitting = false
		if Input.is_action_pressed("Forward") && mining == true:
			force += forward
			speed = 1000 * max_speed
		if Input.is_action_pressed("Backward"):
			force -= forward * 0.5
			speed = 500 * max_speed
		if Input.is_action_pressed("Right"):
			force += right
			speed = 1000 * max_speed
		if Input.is_action_pressed("Left"):
			force -= right
			speed = 1000 * max_speed
	else:
		velocity = current_asteroid.linear_velocity
		look_at(current_asteroid.global_position)
		
	force = force.normalized()

	if force != Vector2.ZERO:
		velocity = velocity.move_toward(force * speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
		
	
	if Input.is_action_just_pressed("Forward") && mining == false:
		$AudioPlayer/Audio_start.play()
		$AudioPlayer.stop()
		$AudioPlayer/Audio_start.volume_db = -10
		$AudioPlayer/Audio_leti.volume_db = -6
	if Input.is_action_just_released("Forward") && mining == false:
		$AudioPlayer.play("AudioFade")
	if $AudioPlayer/Audio_start.get_playback_position() > 10.0:
		#$AudioPlayer/Audio_leti.play(1.0)
		#$AudioPlayer/Audio_start.stop()
		$AudioPlayer/Audio_start.play(1.5)
		
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.slide(collision.get_normal())
	#move_and_collide(velocity * delta)
	
	$HUD/Pohyblive/Kurzor.position = get_global_mouse_position()
	#$HUD/Pohyblive/Kurzor.scale = $Camera2D.zoom * 0.4
	
	$HUD/speed3.value = velocity.length() / 2000 * 100
	
	fuel = fuel - force.length() * consumption * speed / 10000
	
	$HUD/fuel3.value = fuel / 1000 * 100
func _mining():
	if $AnimationPlayer.is_playing() == false:
			$AnimationPlayer.play("Extend")
			await $AnimationPlayer.animation_finished
			mining = true
	else:
		await $AnimationPlayer.animation_finished
		$AnimationPlayer.play_backwards("Extend")
		mining = false
	

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "Mining":
		
		if not current_asteroid == null:
			kameny += 1
			current_asteroid.kameny =- 1
			if current_asteroid.materialy.size() > 0 && global_position.distance_to(current_asteroid.global_position) < 280:
				$HUD/cojsemvytezil.text = current_asteroid.materialy[0]
				if current_asteroid.materialy[0] == "explosit":
					var vybuch = boom.instantiate()
					vybuch.global_position = $Skeleton2D/Kost1/Kost2/Sprite2DMineral.global_position
					get_tree().get_root().get_node("game").add_child(vybuch)
					materialy.append(current_asteroid.materialy[0])
				else:
					materialy.append(current_asteroid.materialy[0])
				current_asteroid.materialy.remove_at(0)
				#$Skeleton2D/Kost1/Kost2/Sprite2DMineral.visible = false
			#print((current_asteroid.global_position - global_position) * get_viewport().get_camera_2d().zoom)
			#print(materialy)
			if current_asteroid.materialy.size() < 1:
				$AnimationPlayer.play_backwards("Extend")
				mining = false
				can_move = true
				print("je to pravda")
				
func _physics_process(delta: float) -> void:
	if not current_asteroid == null:
		if $HUD/Timer.is_stopped() == true:
			$HUD/Timer.start()
		$HUD/Pohyblive/HUD_asteroid2.visible = true
	else:
		$HUD/Pohyblive/HUD_asteroid2.visible = false
	

func _on_timer_timeout() -> void:
	if current_asteroid != null:
		$HUD/Pohyblive/HUD_asteroid2.position = current_asteroid.global_position

func lock_in():
	if can_move:
		can_move = false
	else:
		can_move = true
		
func take_damage(amount: int):
	hp -= amount
	if hp <= 0:
		var scene_name = "res://menu.tscn"
		ResourceLoader.load_threaded_request(scene_name)
		var new_scene = ResourceLoader.load_threaded_get(scene_name)
		get_tree().change_scene_to_packed(new_scene)


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	if anim_name == "Mining":
		if current_asteroid != null:
			if current_asteroid.materialy.size() > 0:
				var material = current_asteroid.materialy[0]
				if material == "gold":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = gold
				if material == "iron":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = iron
				if material == "justarock":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = justarock
				if material == "propulsen":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = propulsen
				if material == "titan":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = titan
				if material == "chargem":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = chargem
				if material == "explosit":
					$Skeleton2D/Kost1/Kost2/Sprite2DMineral.texture = explosit
				#$Skeleton2D/Kost1/Kost2/Sprite2DMineral.visible = true
			


func _on_audio_start_finished() -> void:
	#if Input.is_action_pressed("Forward") && mining == false:
		#$AudioPlayer/Audio_leti.play()
		#print("zvuk došel")
	pass
