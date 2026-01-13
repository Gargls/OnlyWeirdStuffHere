class_name HUD
extends Control

const full_heart = preload("res://Assets/kenney-1-bit/Tiles/modified/half_heart.png")
const empty_heart = preload("res://Assets/kenney-1-bit/Tiles/modified/empty_heart.png")

@onready var heart_container = $Heart_Container
var amount_of_hearts: int = PlayerStats.health
var heart_icons: Array[TextureRect] = []

func update_hearts(current_health: int) -> void:
	for i in amount_of_hearts:
		heart_icons[i].texture = full_heart if i < current_health else empty_heart

func setup_hearts(max_health: int) -> void:
	
	if not is_instance_valid(heart_container):
		await ready
	## Delete existing heart
	print(heart_container.get_child_count(), heart_container.get_children())
	if heart_container.get_child_count() > 0:
		for child in heart_container.get_children():
			child.queue_free()
	print("Test", heart_container.get_children())
	amount_of_hearts = max_health
	for i in amount_of_hearts:
		var heart = TextureRect.new()
		heart.texture = full_heart
		heart.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		heart_container.add_child(heart)
		heart_icons.append(heart)
	update_hearts(PlayerStats.health)
	
