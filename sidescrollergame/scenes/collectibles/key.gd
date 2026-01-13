extends Collectible

@export var amount: int = 1
#@export var key_id: String = "blegh"

func apply_effect(player: Player):
	player.key_pickup()
	queue_free()
