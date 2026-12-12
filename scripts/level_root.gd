extends Node2D
@onready var floorislava: Area2D = $Floor/Floorislava



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_floorislava_body_entered(body: CharacterBody2D) -> void:
	# only works of the body is the player. Added group player to player characterbody2D in node -> groups
	if body.is_in_group("player"):
		get_tree().change_scene_to_file.call_deferred("res://scenes/you_died.tscn")
		# testing whether the floor collision works
		print("sup")
