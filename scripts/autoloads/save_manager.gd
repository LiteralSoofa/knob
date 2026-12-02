extends Node

const SAVE_PATH := "user://save.tres"
const CUR_SAVE_VERSION_CODE: int = 0
var save: Save


func _ready() -> void:
	load_save()
	Events.level_ended.connect(on_level_ended)

func load_save() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		save = load(SAVE_PATH)
	else:
		save = Save.new()
		save_game()


func save_game() -> void:
	ResourceSaver.save(save, SAVE_PATH)



func on_level_ended(level: Level) -> void:
	save.level = level.level + 1
	save_game()
