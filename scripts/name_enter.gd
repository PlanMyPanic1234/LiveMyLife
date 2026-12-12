extends Control
@onready var name_input: LineEdit = $LineEdit

var player_name



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	# saves the player's name
	NameEnter.player_name = name_input.text
	
	# if they leave their name blank, they are just Player
	if NameEnter.player_name.strip_edges() == "":
		NameEnter.player_name = "Player"
	
	get_tree().change_scene_to_file.call_deferred("res://scenes/context.tscn")
