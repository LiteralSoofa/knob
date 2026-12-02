extends Node2D
class_name Game

# static var game_instance: Game

enum BallType {
	BasicBall
}


var levels: Dictionary[int, PackedScene] = {
	0: preload("res://scenes/levels/level_0.tscn"),
	1: preload("res://scenes/levels/level_1.tscn"),
	2: preload("res://scenes/levels/level_2.tscn"),
}

var current_level := 0
const NUM_OF_LEVEL_SCENES = 3

static var instance: Game

@onready var ballSpawnPoint: Node2D = %BallSpawnPoint
@onready var brickSpawnPoint: Node2D = %BrickSpawnPoint
@onready var label_level: Label = %Label_Level
@onready var label_coins: Label = %Label_Coins
@onready var fake_ad: Control = %FakeAd


func _ready() -> void:
	instance = self
	ShopManager.coins_changed.connect(on_coins_changed)
	on_coins_changed(ShopManager.coins)
	
	Events.level_ended.connect(on_level_end)
	
	#ShopItem.set_coins(SaveManager.save.coins)
	current_level = SaveManager.save.level
	
	load_level()


func load_level() -> void:
	label_level.text = "Level: %d" % (current_level + 1)
	var level: Level = levels[current_level % NUM_OF_LEVEL_SCENES].instantiate()
	level.level = current_level
	level.position = brickSpawnPoint.position
	add_child.call_deferred(level)


func on_level_end(_level: Level) -> void:
	current_level += 1
	load_level()


func on_coins_changed(value: int) -> void:
	label_coins.text = "Coins: %d" % value
