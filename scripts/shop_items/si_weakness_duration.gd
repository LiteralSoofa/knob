extends ShopItem
class_name SI_WeaknessDuration


var duration: float = 1


func _init() -> void:
	name = "Weakness Duration"
	default_max_level = 10
	cost_expression = Utils.new_expression("110 * x ** 2 + 600", ["x"])


func buy_implementation() -> void:
	duration = 1 + current_level * .5


func reset() -> void:
	super.reset()
	duration = 1
	reset_complete.emit()
