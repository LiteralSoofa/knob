@abstract
class_name ShopItem

signal bought
signal reset_complete

var current_level: int = 0
var cost_expression: Expression
var name: String
var default_max_level: int = 0
var cost_formula: String
var levelable: bool = true

var cost: int:
	get():
		return cost_expression.execute([current_level])

var is_maxed: bool:
	get():
		return current_level == get_max_level()


@abstract func buy_implementation() -> void


func try_buy() -> bool:
	if ShopManager.coins >= cost:
		var old_cost := cost
		if levelable:
			current_level += 1
		buy_implementation()
		ShopManager.coins -= old_cost
		bought.emit()
		save()
		return true
	
	return false


func get_max_level() -> int:
	return default_max_level


func get_interaction_text() -> String:
	return "Buy $%d" % cost


func save() -> void:
	SaveManager.save.shop_items[name] = current_level
	SaveManager.save_game()


func load_from_save() -> void:
	current_level = SaveManager.save.shop_items.get(name, current_level)
	buy_implementation()


func reset() -> void:
	if levelable:
		current_level = 0
