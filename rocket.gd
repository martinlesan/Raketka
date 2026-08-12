extends CharacterBody2D

var global_pos: Vector2
var global_rot: float
@export var anim_velocity: float
var starting_speed: Vector2
var boom_path = preload("res://boom.tscn")
var smoke: Node2D
func _ready():
	smoke = $Smoke

func _process(delta):
	velocity = Vector2.RIGHT.rotated(rotation) * anim_velocity + starting_speed
	if starting_speed.length() > 0:
		starting_speed -= starting_speed * delta
	move_and_slide()
func launch():
	$AnimationPlayer.play("Unwrap")


func _on_area_2d_body_entered(body: Node2D) -> void:
	#smoke = $Smoke
	var boom = boom_path.instantiate()
	boom.global_position = global_position
	get_tree().get_root().get_node("game").add_child(boom)
	if body.name == "Asteroid" || "Enemy":
		body.take_damage(50)
	smoke.emitting = false
	remove_child(smoke)
	get_tree().get_root().get_node("game").add_child(smoke)
	
	$"..".queue_free()


func _on_smoke_finished() -> void:
	smoke.queue_free()
	print("smoke odstraněn")
