extends Control
class_name TestShop


func _on_button_prestige_pressed() -> void:
	pass # Replace with function body.


func _on_button_reset_pressed() -> void:
	Utils.reset_game()


func _on_button_coins_pressed() -> void:
	ShopManager.coins = 9999999
