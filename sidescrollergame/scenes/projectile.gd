extends Area2D

@export var alive_time:float = 3.0
@export var speed:float = 500
@export var damage:int = 1
@export var sprite:Texture

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = alive_time
	sprite_2d.texture = sprite


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta


func _on_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	
	if body == get_tree().get_first_node_in_group("player"):
		body.on_hurt(global_position, damage)
		queue_free()
	else: queue_free()
