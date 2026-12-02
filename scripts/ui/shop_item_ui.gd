extends Control
class_name ShopItemUI

@export var si_name: String

var si_instance: ShopItem

@onready var label_name: Label = %Label_Name
@onready var label_level: Label = %Label_Level
@onready var button_buy: Button = %Button_Buy
@onready var button_sound: AudioStreamPlayer = %ButtonSound

func _ready() -> void:
	si_instance = ShopManager.get_si_instance(si_name)
	
	if not si_instance:
		queue_free()
		return
	
	ShopManager.coins_changed.connect(on_coins_changed)
	on_coins_changed(ShopManager.coins)
	
	label_name.text = si_instance.name
	reload_texts()


func _on_button_buy_pressed() -> void:
	var success := si_instance.try_buy()
	
	if success:
		button_sound.play()
		reload_texts()


func reload_texts() -> void:
	if not si_instance.name:
		return
	
	if si_instance.levelable:
		label_level.text = "Level: %d" % (si_instance.current_level)
	else:
		label_level.visible = false

	if si_instance.is_maxed:
		button_buy.text = "MAX"
		button_buy.disabled = true
	else:
		button_buy.text = si_instance.get_interaction_text()


func on_coins_changed(coins: int) -> void:
	reload_texts()
	
	if coins >= si_instance.cost and not si_instance.is_maxed:
		button_buy.disabled = false
		return
	
	button_buy.disabled = true
