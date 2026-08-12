extends Weapon

var bullet_path = preload("res://bullet.tscn")
var can_shoot = true

# Called when the node enters the scene tree for the first time.
func _ready():
	super._ready()
	ammo_max = 50
	ammo = 50
	rate_of_fire = 0.1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	

func _on_timer_timeout():
	can_shoot = true

func shoot():
	if extended == true && $AnimationPlayer.is_playing() == false && $Timer_reload.is_stopped():
		#print("shoot")
		if can_shoot == true:
			if ammo > 0:
				ammo -= 2
				if $"../HUD/ammo_count" != null:
					$"../HUD/ammo_count".text = str(ammo)
				#$AudioStreamPlayer.pitch_scale = randf_range(0.98, 1.02)
				$AudioStreamPlayer.play()
				
				$GPUParticles2D.restart()
				$GPUParticles2D2.restart()
				
				var bullet = bullet_path.instantiate()
				bullet.dir = global_rotation
				bullet.pos = $Leva_spaw_bullet.global_position
				bullet.damage = damage
				get_tree().get_root().get_node("game").add_child(bullet)
				
				bullet = bullet_path.instantiate()
				bullet.dir = global_rotation
				bullet.pos = $Prava_spaw_bullet.global_position
				bullet.damage = damage
				get_tree().get_root().get_node("game").add_child(bullet)
				
				can_shoot = false
				$Timer.wait_time = rate_of_fire # divnej error # už ne, ale steně nevím, jestli by to tu tak mělo být
				$Timer.start()
			#else:
				#no_ammo()

func reload():
	$Timer_reload.start()
	print("opravdu reloaded")
	

func _on_timer_reload_timeout() -> void:
	super.reload()
	if $"../HUD/ammo_count" != null:
		$"../HUD/ammo_count".text = str(ammo)
