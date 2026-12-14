extends Area2D

@onready var timer: Timer = $Timer
@onready var sfx_hurt: AudioStreamPlayer2D = $sfx_hurt


func _on_body_entered(body: Node2D) -> void:
	print("-1 dmg")
	sfx_hurt.play()
