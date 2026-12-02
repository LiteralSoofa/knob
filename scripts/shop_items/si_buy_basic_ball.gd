extends ShopItem
class_name SI_BuyBasicBall



func _init() -> void:
	name = "Buy Basic Ball"
	default_max_level = -1
	cost_expression = Utils.new_expression("10 * x ** 2", ["x"])


func buy_implementation() -> void:
	BallManager.spawn_ball(BallManager.BallType.Basic)


func get_max_level() -> int:
	return current_level + BallManager.remaining_num_balls()
