extends CanvasLayer

var asteroids:= {}
var ctverec_path = preload("res://ctverec.tscn")
@onready var bullet_texture = preload("res://bullet_indicator.tres")
var machine_gun_texture = preload("res://Sprites/HUD_machine_gun.svg")
var minigun_texture = preload("res://Sprites/HUD_minigun.svg")
var max_ammo = 50
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.KURZOR = $Pohyblive/Kurzor/AnimationPlayer
	#$ItemList.add_item("", bullet_texture, false)
	#$ItemList.add_item("", bullet_texture, false)
	#$ItemList.add_item()
	$ammo_count.add_theme_color_override("font_color", Color(1, 0, 0))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Minimap/Trojuhelnik.rotation_degrees = Global.PLAYER.rotation_degrees + 90
	$ammo_count_visual.clear()
	for i in range(ceil(float($ammo_count.text) / max_ammo * 11)):
		$ammo_count_visual.add_item("", bullet_texture, false)
		#18.11 / 19.11
		
	if int($ammo_count.text) == 0:
		$ammo_count.label_settings.font_color = Color(1, 0.317, 0)
		$Pohyblive/Kurzor.self_modulate = Color(3, 0.4, 0.247)
	else:
		$ammo_count.label_settings.font_color = Color(0.384, 0.749, 0.706)
		$Pohyblive/Kurzor.self_modulate = Color(1, 1, 1)
		#Color(0.926, 0.364, 0)
	
func _physics_process(delta: float) -> void:
	for i in asteroids.keys():
		if i != null:
			var icon = asteroids[i]
			icon.position = (i.global_position - Global.PLAYER.global_position) / 200
			
func _on_radar_body_entered(body: Node2D) -> void:
	#body.get_node("Asteroid")
	var icon = ctverec_path.instantiate()
	$Minimap/Maska.add_child(icon)
	asteroids[body] = icon

func _on_radar_body_exited(body: Node2D) -> void:
	var smaz = asteroids[body]
	smaz.queue_free()
	asteroids.erase(body)


func _on_player_weapon_changed(current_weapon: Variant) -> void:
	if current_weapon.name == "MachineGun":
		$Sprite2D.texture = machine_gun_texture
		$Sprite2D.position = Vector2(1055.25, 539.121)
	if current_weapon.name == "Minigun":
		$Sprite2D.texture = minigun_texture
		$Sprite2D.position = Vector2(1059, 539.121)
	$ammo_count.text = str(current_weapon.ammo)
	max_ammo = current_weapon.ammo_max




func _on_player_weapon_draw(current_weapon: Variant) -> void:
	if current_weapon.extended == true:
		$AnimationPlayer.play("TurnOn")
	if current_weapon.extended == false:
		$AnimationPlayer.play("TurnOff")


func _on_player_secondary_weapon_draw(current_sec_weapon: Variant) -> void:
	if current_sec_weapon.extended == true:
		$Rockets/AnimationPlayer.play("TurnOn")
	if current_sec_weapon.extended == false:
		$Rockets/AnimationPlayer.play("TurnOff")
