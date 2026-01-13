extends Collectible

func apply_effect(player: Player) -> void:
	player.on_heal()
