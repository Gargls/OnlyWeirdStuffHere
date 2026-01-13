extends Sprite2D

@export_category("SCHMOOOVEMENT")
@export var speed:float = 100.0
@export var somefuckingstuff:bool = true

func _ready() -> void:
	print("Is ready")
	
func _process(delta: float) -> void:
	movement(delta)
	
func movement(delta: float) -> void:
	if Input.is_action_pressed("move_up"):
		position.y -= speed * delta
	if Input.is_action_pressed("move_down"):
		position.y += speed * delta
	if Input.is_action_pressed("move_left"):
		position.x -= speed * delta
	if Input.is_action_pressed("move_right"):
		position.x += speed * delta	
	print(position)
	
