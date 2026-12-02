extends ShopItem
class_name SI_ExplosionSize


var scale_factor: float = 1


func _init() -> void:
	name = "Explosion Size"
	default_max_level = 10
	cost_expression = Utils.new_expression("110 * x ** 2 + 500", ["x"])


func buy_implementation() -> void:
	scale_factor = 1 + current_level * .1


func reset() -> void:
	super.reset()
	scale_factor = 1
	reset_complete.emit()
