extends Node2D

var player_ref: Node2D
var angle := 0.0
@export var orbit_radius := 16.0
@export var orbit_speed := 2.0

func start_orbit(player: Node2D):
	player_ref = player

func _physics_process(delta: float) -> void:
	if not player_ref:
		return
	angle += orbit_speed * delta
	global_position = player_ref.global_position + Vector2.RIGHT.rotated(angle) * orbit_radius
