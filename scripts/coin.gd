extends Area2D

# reference nodes
@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# add 1 coin and clear sprite when player collides 
func _on_body_entered(body: Node2D) -> void:
	game_manager.add_score()
	animation_player.play("pickup")
