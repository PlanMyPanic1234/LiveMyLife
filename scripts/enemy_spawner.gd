extends Node2D

@export var fan_scene: PackedScene

var fan_speed = 900.0
@export var speed_increase = 20.0

var fan_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# wait no. of seconds in the brackets after game starts to begin spawning
	await get_tree().create_timer(2.0).timeout
	
	#Initially spawn 50 fans
	for i in range(65):
		spawn_fan()
	
	# Spawn new fams every second
	var timer = Timer.new()
	add_child(timer)
	
	timer.wait_time = 0.1
	timer.timeout.connect(spawn_fan)
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_fan() -> void:
	# create a new fan
	var fan = fan_scene.instantiate()
	# set the fan's speed, which can be changed down below as more fans are added
	# so then later spawned fans can actually catch up to the player and there isn't
	# this awkward thing where there is only one fan struggling to chase the player
	fan.SPEED = fan_speed
	# actualy add the fan to the scene
	add_child(fan)
	fan.global_position = global_position
	
	# Add count for the number of fans so then their speed increases for the later
	#fans added so then they can catch up with the player
	fan_count += 1
	if fan_count > 65:
		fan_speed += min(fan_speed + speed_increase, 1300.0)
