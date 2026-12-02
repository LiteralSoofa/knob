extends ShopItem
class_name SI_BuyExplosiveBall



func _init() -> void:
	name = "Buy Explosive Ball"
	default_max_level = -1
	cost_expression = Utils.new_expression("20 * x ** 2 + 200", ["x"])


func buy_implementation() -> void:
	BallManager.spawn_ball(BallManager.BallType.Explosive)


func get_max_level() -> int:
	return current_level + BallManager.remaining_num_balls()
