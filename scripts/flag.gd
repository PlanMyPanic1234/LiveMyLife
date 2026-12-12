extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_flag_body_entered(body):
	# only if player collides with flag, not npcs or anything, the player wins the game
	if body.is_in_group("player"):
		get_tree().change_scene_to_file.call_deferred("res://scenes/you_win.tscn")
