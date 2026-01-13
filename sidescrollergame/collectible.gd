extends Node2D
class_name Collectible

signal collected(by:Node)

@export var Arschbacke = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("body_entered", _on_body_entered)
	
func _on_body_entered(body: Node2D):
	if body is Player:
		apply_effect(body)
		emit_signal("collected", body)
		queue_free()
		
		
func apply_effect(player: Player):
	pass
