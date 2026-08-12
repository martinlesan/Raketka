extends Node2D

class_name Weapon

@onready var extended = false
var ammo: int
var ammo_max: int

var damage: int = 5
var rate_of_fire: float = 1

var kurzor_anim
# Called when the node enters the scene tree for the first time.
func _ready():
	await get_tree().process_frame
	kurzor_anim = Global.PLAYER.get_node("HUD/Pohyblive/Kurzor/AnimationPlayer")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func draw_weapon():
	if extended == false:
		$AnimationPlayer.play("Extend")
		#await $AnimationPlayer.animation_finished
		extended = true
		if kurzor_anim != null:
			kurzor_anim.play("Kurzor_battle")
	else:
		$AnimationPlayer.play_backwards("Extend")
		extended = false
		kurzor_anim.play_backwards("Kurzor_battle")
		
func reload():
	ammo = ammo_max
func no_ammo():
	kurzor_anim.play("No_ammo")
	
