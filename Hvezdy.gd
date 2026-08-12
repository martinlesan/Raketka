extends Node2D

var hvezda_path = preload("res://hvezda.tscn")
# Called when the node enters the scene tree for the first time.
func _ready():
	for i in 1000:
		var hvezda = hvezda_path.instantiate()
		hvezda.position = Vector2(randi_range(-8000, 8000), randi_range(-4000, 4000))
		add_child(hvezda)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
