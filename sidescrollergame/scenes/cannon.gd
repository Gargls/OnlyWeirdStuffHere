extends Node2D

@export var first_shot_time:float = 3
@export var shoot_time:float = 3
@export var projectile:PackedScene


@onready var marker_2d: Marker2D = $Marker2D
@onready var timer: Timer = $Timer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = first_shot_time
	timer.start()

func _on_timer_timeout() -> void:
	var b = projectile.instantiate()
	timer.wait_time =  shoot_time

	owner.add_child(b)
	b.transform = marker_2d.global_transform
	b.speed = 200
	b.alive_time = 5
	b.timer.start()
	
