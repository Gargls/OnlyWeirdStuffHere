extends Node2D

var health: int = 2
var open_door:PackedScene = preload("res://scenes/statics/open_door.tscn")

@onready var label: Label = $Label

func _ready() -> void:
	label.text = str(health)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		for n in body.get_children():
			if n.is_in_group("key"):
				if health > 0:
					insert_key()
					n.queue_free()
				else:
					break

func insert_key():
	
	health -= 1
	update_health()
	if health <= 0:
		var opened_door = open_door.instantiate()
		get_parent().add_child(opened_door)
		opened_door.global_position = global_position
		
		queue_free()

func update_health():
	label.text = str(health)
