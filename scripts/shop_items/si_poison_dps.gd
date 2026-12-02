extends ShopItem
class_name SI_PoisonDPS


var dps := 1.0


func _init() -> void:
	name = "Poison DPS"
	default_max_level = 10
	cost_expression = Utils.new_expression("110 * x ** 2 + 600", ["x"])


func buy_implementation() -> void:
	dps = 1 + current_level ** 1.5


func reset() -> void:
	super.reset()
	dps = 1
	reset_complete.emit()
