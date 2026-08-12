extends GPUParticles2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var screen_size = get_viewport().get_visible_rect().size
	#emitting = true
	$Smoke2.emitting = true
	$Explosion.emitting = true
	$Explosion2.emitting = true
	#$CanvasLayer/ColorRect.material.set_shader_parameter("center", $CanvasLayer/ColorRect.global_position + $CanvasLayer/ColorRect.size * 0.5 / screen_size)
	
	$CanvasLayer/ColorRect.position = $".".position - Vector2(screen_size.x / 2, screen_size.y / 2)
	$CanvasLayer/AnimationPlayer.play("Shockwave")
	$AudioStreamPlayer2D.play()
	#$AnimationPlayer.play("Shockwave")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_finished() -> void:
	#queue_free()
	pass


func _on_gpu_particles_2d_finished() -> void:
	queue_free()
