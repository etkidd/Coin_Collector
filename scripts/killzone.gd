extends Area2D

@onready var timer = $Timer;
@onready var sfx_death: AudioStreamPlayer2D = $sfx_death

# start timer when player hits killzone
func _on_body_entered(body: Node2D) -> void:
	print("yikes...")
	sfx_death.play()
	Engine.time_scale = 0.5 # halve game speed
	body.get_node("CollisionShape2D").queue_free() # remove player collider
	timer.start()
	
# reload scene when timer expires
func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
