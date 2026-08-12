extends RigidBody2D

#@onready var rotating_speed = randi_range(-5, 5)
#@onready var speed = randi_range(100, 400)
#@onready var direction = randi_range(0, 360)
@onready var hp_max = 100
@onready var hp_min = 0
@onready var hp = hp_max
@onready var players = get_tree().get_nodes_in_group("player")
@onready var kameny = 100
var materialy = []

func _ready() -> void:
	for i in randi_range(5, 20):
		var random_cislo = randi_range(1, 100)
		if random_cislo < 26:
			materialy.append("justarock")
		elif random_cislo < 51:
			materialy.append("iron")
		elif random_cislo < 76:
			materialy.append("propulsen")
		elif random_cislo < 86:
			materialy.append("titan")
		elif random_cislo < 91:
			materialy.append("gold")
		elif random_cislo < 96:
			materialy.append("explosit")
		elif random_cislo < 101:
			materialy.append("chargem")

func _process(delta):
	#rotation_degrees += rotating_speed
	pass
	$cotuvubecje.text = str(materialy)
	
func take_damage(amount: int):
	hp -= amount
	if hp <= 0:
		$"..".queue_free()


func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton && event.button_index == MOUSE_BUTTON_RIGHT && event.pressed:
		print("Pravé kliknutí na objekt:", self.name)
		var player = players[0]
		if global_position.distance_to(player.global_position) < 280 && materialy.size() > 0:
			Global.PLAYER.current_asteroid = $"."
			Global.PLAYER._mining()
			Global.PLAYER.lock_in()
			print("jsme dost blízko")
		elif Global.PLAYER.can_move == false:
			Global.PLAYER.lock_in()
