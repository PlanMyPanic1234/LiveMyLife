extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player = get_tree().get_first_node_in_group("player")
@export var max_lead = 1

@export var SPEED = 910.0
const JUMP_VELOCITY = -1800.0

var jump_timer = 0
var forward_timer = 0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	jump_timer -= delta
	
	if jump_timer <= 0:
		if is_on_floor():
			if randf() <= 0.5:
				animated_sprite_2d.animation = "jump"
				velocity.y = JUMP_VELOCITY
		jump_timer = randf_range(0.00001, 0.5)
		
	forward_timer -= delta
	
	if forward_timer <= 0:
		if is_on_floor():
			if randf() <= 0.5 and global_position.x < player.global_position.x + max_lead:
				animated_sprite_2d.animation = "running"
				velocity.x = SPEED
		forward_timer = randf_range(0.000000001, 0.000003)
	

	move_and_slide()

func die():
	get_tree().change_scene_to_file.call_deferred("res://scenes/you_died.tscn")

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()
