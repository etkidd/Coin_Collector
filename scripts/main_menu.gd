extends Node2D

# create empty button variable
var button_type = null

# set button to start
func _on_start_pressed() -> void:
	button_type = "start"
	# hide logos
	$Logo/Icon.hide()
	$Logo/Icon2.hide()
	# begin fade animation
	$Fade_Transition.show()
	$Fade_Transition/Fade_Timer.start()
	$Fade_Transition/AnimationPlayer.play("fade_out")

# open settings menu
func _on_options_pressed() -> void:
	button_type = "settings"
	# temporarily hide main menu to swap to settings
	$"Buttton Manager/Menu".show()
	$"Buttton Manager/Start".hide()
	$"Buttton Manager/Quit".hide()
	$"Buttton Manager/Settings".hide()

# exits game
func _on_quit_pressed() -> void:
	get_tree().quit()
	
# change scenes depending on pressed button
func _on_fade_timer_timeout() -> void:
	if (button_type == "start"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	#elif (button_type == "settings"):
		#get_tree().change_scene_to_file("")

# return to main menu when back button is pressed
func _on_back_pressed() -> void:
	$"Buttton Manager/Menu".hide()
	$"Buttton Manager/Start".show()
	$"Buttton Manager/Quit".show()
	$"Buttton Manager/Settings".show()
