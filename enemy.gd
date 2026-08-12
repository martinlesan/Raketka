extends CharacterBody2D

@onready var hp_max = 100
@onready var hp_min = 0
@onready var hp = hp_max
@export var speed = 1000.0
@export var acceleration = 1000.0
@export var friction := 600.0
var barriers: Array
var compas: Vector2
@export var goap: GOAP
var player_visible: bool = false
@onready var weapon = $MachineGun

func _ready() -> void:
	$MachineGun.draw_weapon()
	goap.owner = self
	
	
func _process(delta: float) -> void:
	goap.make_a_plan()
	$"../Label".global_position = global_position + Vector2(0, 200)
	$"../Label2".global_position = global_position + Vector2(0, 250)
	$"../Label2".text = str(weapon.ammo)
	#find()
	
	velocity = velocity.move_toward(compas * speed, acceleration * delta)
	if compas.length() == 0:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	#rotation = velocity.angle()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.slide(collision.get_normal())
	
	$RayCast2D.global_rotation = 0
	$RayCast2D.target_position =  Global.PLAYER.global_position - global_position
	if $RayCast2D.is_colliding() && global_position.distance_to(Global.PLAYER.global_position) < 1000 && $RayCast2D.get_collider() == Global.PLAYER:
		player_visible = true
		#look_at(Global.PLAYER.global_position)
		#$MachineGun.shoot()
	else:
		player_visible = false
	# 3.12. udělal jsem, že mě nevídí přes asteroidy, teď jen fixnout, aby šli reálně od těch asteroidů
	#if $MachineGun.ammo == 0:
		#$MachineGun.reload()
		# 26.11. SKONČIL JSEM TADY - vylepšit kolize!, udělat lepší reload, particle on impact
	# 24.11. SKONČIL JSEM TADY - nepřátele mi hýbou s kurzorem - nic moc pocit, fixnout prosím -> machine_gun
func take_damage(amount: int):
	hp -= amount
	if hp <= 0:
		$"..".queue_free()
func find():
	$"../Label".text = "find"
	rotation = lerp_angle(rotation, velocity.angle(), 0.1)
	compas = Vector2.ZERO
	#look_at(Global.PLAYER.global_position)
	#velocity = Vector2.RIGHT.rotated(rotation) * 100
	
	for i in barriers:
		if (global_position - i.global_position).length() < velocity.length() / 2:
			compas += (global_position - i.global_position) * 2 * (velocity.length() / 2 - (global_position - i.global_position).length())
			#print((global_position - i.global_position).length())
	compas = compas.normalized()
	compas += (Global.PLAYER.global_position - global_position).normalized() * 0.9
	#velocity = compas.normalized() * 100
	compas = compas.normalized()
	
func shoot():
	rotation = lerp_angle(rotation, (Global.PLAYER.global_position - global_position).angle(), 0.1)
	#rotation_degrees = rad_to_deg((Global.PLAYER.global_position - global_position).angle())
	$MachineGun.shoot()
	$"../Label".text = "shoot"
	
func flee():
	compas = global_position - Global.PLAYER.global_position
	compas = compas.normalized()
	rotation = lerp_angle(rotation, velocity.angle(), 0.1)
	$"../Label".text = "flee"
	
func reload():
	if $MachineGun/Timer_reload.is_stopped() == true:
		$MachineGun.reload()
		print("reloaded")
		$"../Label".text = "reloading"
func _on_area_2d_body_entered(body: Node2D) -> void:
	barriers.append(body)
	

func _on_area_2d_body_exited(body: Node2D) -> void:
	barriers.erase(body)
