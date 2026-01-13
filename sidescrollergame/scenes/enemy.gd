extends RigidBody2D

@export var damage:int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		
		body.on_hurt(global_position, damage)
		print("Hurt?")
