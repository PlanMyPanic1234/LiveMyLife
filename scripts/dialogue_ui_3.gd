extends Control
@onready var rich_text_label: RichTextLabel = $DialogueBox/RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# add custom name to the dialogue text
	$DialogueBox/RichTextLabel.text = "Is that " + NameEnter.player_name + "??!?!?"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
