extends Node


func new_expression(expression: String, input_names: PackedStringArray = PackedStringArray()) -> Expression:
	var obj := Expression.new()
	obj.parse(expression, input_names)
	return obj


func reset_game() -> void:
	SaveManager.save = Save.new()
	SaveManager.save_game()
