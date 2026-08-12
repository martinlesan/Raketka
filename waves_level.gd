extends Node2D

var asteroid = preload("res://asteroid.tscn")
var enemy = preload("res://enemy.tscn")
var spawn_rate = [2, 4 , 5, 5, 8, 10, 14, 14, 20, 25, 30, 30, 50]
var difficulty = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 50:
		spawn_asteroid()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.PLAYER.global_position.x > 8000:
		Global.PLAYER.global_position.x = 7990
		Global.PLAYER.velocity = Global.PLAYER.velocity * -0.2
	if Global.PLAYER.global_position.x < -8000:
		Global.PLAYER.global_position.x = -7990
		Global.PLAYER.velocity = Global.PLAYER.velocity * -0.2
	if Global.PLAYER.global_position.y > 4000:
		Global.PLAYER.global_position.y = 3990
		Global.PLAYER.velocity = Global.PLAYER.velocity * -0.2
	if Global.PLAYER.global_position.y < -4000:
		Global.PLAYER.global_position.y = -3990
		Global.PLAYER.velocity = Global.PLAYER.velocity * -0.2
		

func spawn_asteroid():
	var random_spawn
	var asteroid_instance
	random_spawn = Vector2(randi_range(-8000, 8000), randi_range(-4000, 4000))
	while random_spawn.distance_to(Global.PLAYER.global_position) < 500:
		random_spawn = Vector2(randi_range(-8000, 8000), randi_range(-4000, 4000))
	asteroid_instance = asteroid.instantiate()
	asteroid_instance.get_node("Asteroid").global_position = random_spawn
	asteroid_instance.get_node("Asteroid").linear_velocity = Vector2(randi_range(-200, 200), randi_range(-200, 200))
	asteroid_instance.get_node("Asteroid").angular_velocity = randf_range(-4, 4)
	var scale = randf_range(0.5, 1.2)
	asteroid_instance.get_node("Asteroid").get_node("Sprite2D").scale = Vector2(scale, scale) / 2
	asteroid_instance.get_node("Asteroid").get_node("CollisionShape2D").scale = Vector2(scale, scale)
	get_tree().get_root().get_node("game").add_child(asteroid_instance)


func _on_timer_spawn_asteroids_timeout() -> void:
	while get_tree().get_nodes_in_group("asteroid").size() < 50:
		for i in 10:
			spawn_asteroid()
	print(get_tree().get_nodes_in_group("asteroid").size())

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("asteroid"):
		body.get_parent().queue_free()

func spawn_enemy():
	var random_spawn
	var enemy_instance
	random_spawn = Vector2(randi_range(-8000, 8000), randi_range(-4000, 4000))
	while random_spawn.distance_to(Global.PLAYER.global_position) < 1500:
		random_spawn = Vector2(randi_range(-8000, 8000), randi_range(-4000, 4000))
	enemy_instance = enemy.instantiate()
	enemy_instance.global_position = random_spawn
	get_tree().get_root().get_node("game").add_child(enemy_instance)



func _on_timer_spawn_enemies_timeout() -> void:
	for i in spawn_rate[difficulty]:
		spawn_enemy()
	print(spawn_rate[difficulty])
	if difficulty < 12:
		difficulty += 1
