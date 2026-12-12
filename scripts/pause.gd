extends Control

# reset animations
func _ready() -> void:
	$AnimationPlayer.play("RESET")

# menu fades out on resume
func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

# menu fades in on esc
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

# opens pause menu if not already open
func openMenu():
	if(Input.is_action_just_pressed("esc") && get_tree().paused == false):
		pause()
	elif (Input.is_action_just_pressed("esc") && get_tree().paused):
		resume()
	
# resumes game
func _on_resume_pressed() -> void:
	resume()

# exits game
func _on_quit_pressed() -> void:
	get_tree().quit()

# call functions
func _process(delta: float) -> void:
	openMenu()
