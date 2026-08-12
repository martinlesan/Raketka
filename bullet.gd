extends CharacterBody2D

var pos: Vector2
var dir: float
var speed = 4000
var damage = 5
@onready var ray = $RayCast2D

func _ready():
	global_position = pos
	global_rotation = dir
	velocity = Vector2.ZERO
	velocity = Vector2.from_angle(dir) * speed
	await get_tree().create_timer(5.0).timeout
	queue_free()
	
func _process(delta):
	move_and_slide()

	if ray.is_colliding():
		var hit_object = ray.get_collider()
		hit_object.take_damage(damage)
		#print("Trefil jsem:", hit_object.name)
		#$GPUParticles2D.emitting = true
		queue_free()
