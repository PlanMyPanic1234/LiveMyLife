extends Node2D
@onready var button: Button = $CanvasLayer1/Button
@onready var button_2: Button = $CanvasLayer2/Button2
@onready var button_3: Button = $CanvasLayer3/Button3
@onready var button_4: Button = $CanvasLayer4/Button4


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	$CanvasLayer1.visible = false
	$CanvasLayer2.visible = true
	$CanvasLayer3.visible = false
	$CanvasLayer4.visible = false

func _on_button_2_pressed() -> void:
	$CanvasLayer3.visible = true
	$CanvasLayer1.visible = false
	$CanvasLayer2.visible = false
	$CanvasLayer4.visible = false


	
func _on_button_3_pressed() -> void:
	
	$CanvasLayer4.visible = true
	$CanvasLayer1.visible = false
	$CanvasLayer3.visible = false
	$CanvasLayer2.visible = false

func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://scenes/instructions.tscn")
	
