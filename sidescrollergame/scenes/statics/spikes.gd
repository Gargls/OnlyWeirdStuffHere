extends Node2D

@export var damage: int = 1
var overlapping_player:Player = null

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		overlapping_player = body
		print("Hurt player")
		body.on_hurt(global_position, damage)
		_continue_hurt_player()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == overlapping_player:
		overlapping_player = null
		
		
func _continue_hurt_player():
	if overlapping_player != null:
		overlapping_player.on_hurt(global_position, damage)
		await overlapping_player.invul_ended
		_continue_hurt_player()
