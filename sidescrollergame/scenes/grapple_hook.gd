class_name GrapplingHook
extends Node2D

##################
## Export VARs

@export var rest_length:float = 2
@export var stiffness:float = 10.0
@export var dampness:float = 2.0
@export var strength:float = 200
@export var ray_offset = deg_to_rad(5)

@export var max_ammo:int = 3

##################
## Onready VARs
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var charges: Label = $charges


@onready var targeting_reticule: Node2D = $"Targeting Reticule"
@onready var targeting_sprite: Sprite2D = $"Targeting Reticule/Sprite2D"
@onready var recharge: Timer = $Recharge

@onready var player:CharacterBody2D = get_parent()
@onready var rope: Line2D = $Line2D

@onready var ray_right: RayCast2D = $ray_right
@onready var ray_left: RayCast2D = $ray_left
@onready var ray_center: RayCast2D = $ray_center

@onready var ray_group:Array = [ray_center, ray_left, ray_right]

##################
## Rope_Mechanics



@export var grapple_max_duration: float = 2.0
var grapple_time: float = 0.0
var rope_start_color: Color = Color.WHITE
var rope_end_color: Color = Color.RED

var recharge_timer_modified: bool = false
var grapple_recharge_multiplier:float = 0.5
var default_recharge_time:float = 2.0

var current_rope_length
@export var rope_length:float = 200

var launched:bool = false
var target:Vector2

var remaining_ammo:int 



func _ready() -> void:
	var image: Image = rope.texture.get_image()
	image.rotate_90(CLOCKWISE)
	var rotated_image = ImageTexture.create_from_image(image)
	rope.texture = rotated_image
	remaining_ammo = max_ammo
func _physics_process(delta: float) -> void:
	var player = get_parent() as Player
	if player and !player.inv_timer.is_stopped():
		recharge.paused = true
	else:
		recharge.paused = false
	
	
	if remaining_ammo >= max_ammo:
		recharge.stop()
	if launched: 
		handle_grapple(delta)
		grapple_time += delta
		var t = clamp(grapple_time / grapple_max_duration, 0.0, 1.0)
		rope.modulate = rope_start_color.lerp(rope_end_color, t)
		if grapple_time >= grapple_max_duration:
			release()
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_progress_bar()
	_handle_input()
	if Input.is_action_just_pressed("grapple") and remaining_ammo != 0:
		launch()
		if launched: remaining_ammo -= 1
		if recharge.is_stopped():
			recharge.start()
			
	elif Input.is_action_just_released("grapple"):
		release()

func _handle_input():
	var base_dir:Vector2 = (get_global_mouse_position() - global_position).normalized()
	
	for ray in ray_group:
		ray.target_position.x = 150
		ray.target_position.y = 0
	targeting_reticule.look_at(global_position + base_dir)
	var dir := (to_global(ray_center.target_position) - targeting_reticule.global_position).normalized()
	targeting_sprite.position = dir * 100
	
	ray_center.look_at(global_position + base_dir)
	ray_left.look_at(global_position + base_dir.rotated(-ray_offset))
	ray_right.look_at(global_position + base_dir.rotated(ray_offset))
	
	var any_hit := false
	for ray in ray_group:
		if ray.is_colliding():
			any_hit = true
			break
	targeting_sprite.modulate = Color.RED if any_hit else Color.WHITE
	

func launch():
	print("launch")
	var tilemap: TileMapLayer = get_tree().get_first_node_in_group("tilemap")
	
	for ray in ray_group:
		
		if ray.is_colliding():
			
			var hit_point = ray.get_collision_point()
			var direction_to_tile = (hit_point - player.global_position).normalized()
			# Small offset value in pixels (adjust if needed)
			var offset_amount := 1.0
			# Offset slightly upward if the hit is above the player
			if hit_point.y < player.global_position.y:
				hit_point.y -= offset_amount
			# Offset slightly left if the player is aiming left
			if direction_to_tile.x < -0.1:
				hit_point.x -= offset_amount
			target = hit_point
			
			var local_pos = tilemap.to_local(target)
			var tile_coords = tilemap.local_to_map(local_pos)
			var tilemap_data = tilemap.get_cell_tile_data(tile_coords)
			var can_grapple = tilemap_data and tilemap_data.has_custom_data("grappleable") and tilemap_data.get_custom_data("grappleable")
			
			if can_grapple:
				print(can_grapple)
				launched = true
				
				reset_grapple_time()
				rope.show()
				break
			print("Hit Point:", target)
			print("Tile Coords:", tile_coords)
	


func release():
	launched = false
	reset_grapple_time()
	rope.hide()

func handle_grapple(delta):
	var target_dir = player.global_position.direction_to(target)
	var direction = target - global_position
	var target_dist = player.global_position.distance_to(target)

	# Break the rope if it stretches too far
	if target_dist > rope_length:
		release()
		return

	# Simulate spring tension: longer = stronger pull
	var displacement = target_dist - rest_length
	var spring_force_mag = stiffness * displacement * 0.8
	var damping_force = -dampness * player.velocity.dot(target_dir)
	var total_force = (spring_force_mag + damping_force) * target_dir

	player.velocity += total_force * strength * delta
	update_rope()

func update_rope():
	rope.set_point_position(1, to_local(target))

func update_progress_bar():
	progress_bar.max_value = recharge.wait_time
	progress_bar.value = recharge.time_left
	progress_bar.min_value = 0
	progress_bar.modulate = Color.BISQUE
	
	charges.text = str(remaining_ammo)

func _on_recharge_timeout() -> void:
	if remaining_ammo < max_ammo:
		remaining_ammo += 1
		print(remaining_ammo)

func reset_grapple_time():
	grapple_time = 0.0
	rope.modulate = rope_start_color  # Reset color

	
