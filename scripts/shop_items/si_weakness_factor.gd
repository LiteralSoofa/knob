extends ShopItem
class_name SI_WeaknessFactor


var factor := 1.1


func _init() -> void:
	name = "Weakness Factor"
	default_max_level = 10
	cost_expression = Utils.new_expression("110 * x ** 2 + 600", ["x"])


func buy_implementation() -> void:
	factor = 1.1 + current_level ** .1


func reset() -> void:
	super.reset()
	factor = 1.1
	reset_complete.emit()
