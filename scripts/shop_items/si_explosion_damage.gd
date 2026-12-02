extends ShopItem
class_name SI_ExplosionDamage


var damage: int = 1


func _init() -> void:
	name = "Explosion Damage"
	default_max_level = 10
	cost_expression = Utils.new_expression("110 * x ** 2 + 500", ["x"])


func buy_implementation() -> void:
	damage = (current_level + 1) * (current_level + 1)


func reset() -> void:
	super.reset()
	damage = 1
	reset_complete.emit()
