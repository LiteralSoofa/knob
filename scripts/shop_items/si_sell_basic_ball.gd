extends ShopItem
class_name SI_SellBasicBall


func _init() -> void:
	name = "Sell Basic Ball"
	default_max_level = -1
	cost_expression = Utils.new_expression("0", ["x"])
	levelable = false


func buy_implementation() -> void:
	BallManager.despawn_ball(BallManager.BallType.Basic)


func get_max_level() -> int:
	return len(BallManager.balls[BallManager.BallType.Basic])


func get_interaction_text() -> String:
	return "Sell"
