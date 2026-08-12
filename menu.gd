extends Control

var progress = []
var scene_name = "res://waves_level.tscn"
var scene_load_status = 0

func _ready() -> void:
	var cursor_texture
	var cursor_texture2
	cursor_texture = preload("res://Sprites/kurzor1j.png")
	cursor_texture2 = preload("res://Sprites/kurzor2j.png")
	Input.set_custom_mouse_cursor(cursor_texture, Input.CURSOR_ARROW, Vector2(11, 11))
	Input.set_custom_mouse_cursor(cursor_texture2, Input.CURSOR_POINTING_HAND, Vector2(11, 11))
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
func _on_button_pressed() -> void:
	ResourceLoader.load_threaded_request(scene_name)
	$VBoxContainer/Control/Label2.text = "Loading..."
	
	$VBoxContainer/Control/ProgressBar.show()
	$VBoxContainer/Control/Label.show()
	$VBoxContainer/Control/Label2.show()
	$VBoxContainer/Button.hide()
	$VBoxContainer/Button_quit.hide()
	
func _process(delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_name, progress)
	$VBoxContainer/Control/Label.text = str(floor(progress[0] * 100))+ "%"
	$VBoxContainer/Control/ProgressBar.value = progress[0] * 100
	if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene = ResourceLoader.load_threaded_get(scene_name)
		get_tree().change_scene_to_packed(new_scene)


func _on_button_quit_pressed() -> void:
	get_tree().quit()
