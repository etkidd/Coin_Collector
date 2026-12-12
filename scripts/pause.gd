extends Control

# reset animations at start
func _ready() -> void:
	$AnimationPlayer.play("RESET")

# menu fades out on resume
func resume():
	# bug here that plays animation on space key release? 
	# reminder to solve later cause idk bro
	get_tree().paused = false # unpauses scene
	$AnimationPlayer.play_backwards("blur")
	
# menu fades in on esc
func pause():
	get_tree().paused = true # pauses scene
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
