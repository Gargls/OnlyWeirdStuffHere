extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@export var terrain_detector: RayCast2D
@export var footsteps_player: AudioStreamPlayer2D

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if is_on_floor() && direction != 0:
		play_terrain_sound()
	move_and_slide()

func get_cell_data():
	return terrain_detector.get_cell_data()

func play_terrain_sound():
	var cell_data = get_cell_data()
	if cell_data:
		var material_type = cell_data["material_type"]
		footsteps_player.play_footstep_sound(material_type)
	elif cell_data == null:
		footsteps_player.play_footstep_sound(2)
