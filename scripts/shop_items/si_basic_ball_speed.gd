extends ShopItem
class_name SI_BasicBallSpeed


var speed_factor: float = 1


func _init() -> void:
	name = "Basic Ball Speed"
	default_max_level = 10
	cost_expression = Utils.new_expression("100 * x ** 2 + 300", ["x"])
	

func buy_implementation() -> void:
	speed_factor = 1 + current_level * .1


func reset() -> void:
	super.reset()
	speed_factor = 1
	reset_complete.emit()
