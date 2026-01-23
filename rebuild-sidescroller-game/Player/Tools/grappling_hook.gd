extends Node2D

## Grappling Hook Visual
@export var targeting_reticule: Sprite2D
@export var max_distance: float = 300.0

## Grappling Hook RayCasts
@export var ray_offset := deg_to_rad(10.0)
var raygroup: Array[RayCast2D] = [$Ray_Group/Ray_Center, $Ray_Group/Ray_Left, $Ray_Group/Ray_Right]

@onready var ray_center: RayCast2D = $Ray_Group/Ray_Center
@onready var ray_left: RayCast2D = $Ray_Group/Ray_Left
@onready var ray_right: RayCast2D = $Ray_Group/Ray_Right

var launched: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	handle_aiming()

func handle_aiming() -> void:
	var mouse_position: Vector2 = get_global_mouse_position()
	var direction: Vector2 = (mouse_position - global_position).normalized()
	var angle: float = direction.angle()
	self.rotation = angle
	if ray_center && ray_left && ray_right:
		ray_center.look_at(global_position + direction)
		ray_left.look_at(global_position + direction.rotated(-ray_offset))
		ray_right.look_at(global_position + direction.rotated(ray_offset))
