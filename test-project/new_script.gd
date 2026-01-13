extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Test")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print("Delta time: %f" % delta)
