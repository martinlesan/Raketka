extends ProgressBar

@export var parent: Node2D
var max_value_amount
var min_value_amount
# Called when the node enters the scene tree for the first time.
func _ready():
	max_value_amount = parent.hp_max
	min_value_amount = parent.hp_min


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	global_position = parent.global_position
	global_position.x -= 50
	global_position.y += 80
	
	
	self.value = parent.hp
	if parent.hp != max_value_amount:
		self.visible = true
		if parent.hp == min_value_amount:
			self.visible = false
	else:
		self.visible = false
