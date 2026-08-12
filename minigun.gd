extends Weapon

var bullet_path = preload("res://bullet.tscn")
var can_shoot = true
var rolling_speed = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
	ammo_max = 200
	ammo = 200

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if rolling_speed > 0:
		rolling_speed -= 1 * delta * 10
	if rolling_speed > 50:
		rolling_speed = 50
	#print(rolling_speed)
	$AudioRolling.volume_db = rolling_speed * 4 - 200
	if $AudioRolling.get_playback_position() > 3:
		$AudioRolling.play()
	#$AudioRolling.volume_db = 0
func _on_timer_timeout() -> void:
	can_shoot = true

func shoot():
	if extended == true && $AnimationPlayer.current_animation != "Extend" && $Timer_reload.is_stopped():
		if can_shoot == true:
			if ammo > 0:
				ammo -= 1
				if $"../HUD/ammo_count" != null:
					$"../HUD/ammo_count".text = str(ammo)
				var bullet = bullet_path.instantiate()
				bullet.dir = global_rotation
				bullet.pos = $Telo/Kruhy/Spawn_bullet.global_position + Vector2.RIGHT.rotated(global_rotation - 90) * randi_range(-5, 5)
				get_tree().get_root().get_node("game").add_child(bullet)
				can_shoot = false
				$AnimationPlayer.play("Shooting")
				$Timer.start()
				$AudioShot.play()
				
				if $AudioStartRolling.playing == false && rolling_speed < 2:
					$AudioStartRolling.play()
					
				if rolling_speed < 30:
					rolling_speed = 30
				rolling_speed += 4
				
				if $AudioRolling.playing == false && rolling_speed > 2:
					$AudioRolling.play()

func reload():
	$Timer_reload.start()



func _on_timer_reload_timeout() -> void:
	super.reload()
	if $"../HUD/ammo_count" != null:
		$"../HUD/ammo_count".text = str(ammo)
