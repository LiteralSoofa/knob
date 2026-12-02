extends ShopItem
class_name SI_BuyWeaknessBall



func _init() -> void:
	name = "Buy Weakness Ball"
	default_max_level = -1
	cost_expression = Utils.new_expression("25 * x ** 2 + 400", ["x"])


func buy_implementation() -> void:
	BallManager.spawn_ball(BallManager.BallType.Weakness)


func get_max_level() -> int:
	return current_level + BallManager.remaining_num_balls()
