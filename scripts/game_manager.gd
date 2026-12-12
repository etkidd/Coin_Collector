extends Node

# create score variable
var score = 0

# reference nodes
@onready var score_label: Label = $ScoreLabel

# adds score to text
func add_score():
	score += 1
	score_label.text = "You collected " + str(score) + " coins!"
