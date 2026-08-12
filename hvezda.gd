extends Node2D

@onready var texture1 = preload("res://Sprites/Hvezdy/Hvezda1.svg")
@onready var texture2 = preload("res://Sprites/Hvezdy/Hvezda2.svg")
#@onready var texture3 = preload("res://Sprites/Hvezdy/Hvezda3.svg")
# Called when the node enters the scene tree for the first time.
func _ready():
	var random = randi_range(1, 2)
	if random == 1:
		$Sprite2D.texture = (texture1)
	if random == 2:
		$Sprite2D.texture = (texture2)
	#if random == 3:
		#$Sprite2D.texture = (texture3)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
