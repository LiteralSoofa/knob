extends Node
class_name PrestigeManager

var prestige_factor: int = 0

func _ready() -> void:
	prestige_factor = SaveManager.save.prestige_points
