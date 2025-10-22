extends Control

func _ready():
	visible = false

func resume():
	get_tree().paused = false
	visible = false

func pause():
	get_tree().paused = true
	visible = true

func testEsc():
	if Input.is_action_just_pressed("pause") and  !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("pause") and get_tree().paused:
		resume()


func _on_resume_pressed() -> void:
	resume() 

func _on_restart_pressed() -> void:
	resume()
	get_tree().reload_current_scene() 

func _on_exit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/mainmenu.tscn")
	
	
func _process(delta: float) -> void:
	testEsc()
