extends ShopItem
class_name SI_MaxNumOfBalls


const INITIAL_MAX: int = 50


func _init() -> void:
	name = "Max Number of Balls"
	default_max_level = 50
	cost_expression = Utils.new_expression("125 * x ** 2 + 1000", ["x"])


func buy_implementation() -> void:
	BallManager.max_num_balls = INITIAL_MAX + current_level
