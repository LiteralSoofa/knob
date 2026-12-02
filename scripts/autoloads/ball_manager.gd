extends Node

signal ball_spawned
signal ball_despawned

enum BallType {
	Basic,
	Explosive,
	Poison,
	Weakness,
}

const BALL_SCENES: Dictionary[BallType, PackedScene] = {
	BallType.Basic: preload("res://scenes/balls/basic_ball.tscn"),
	BallType.Explosive: preload("res://scenes/balls/explosive_ball.tscn"),
	BallType.Poison: preload("res://scenes/balls/poison_ball.tscn"),
	BallType.Weakness: preload("res://scenes/balls/weakness_ball.tscn"),
}

const SPAWN_POINT := Vector2(360, 520)

@onready var balls: Dictionary[BallType, Array] = {
	BallType.Basic: [],
	BallType.Explosive: [],
	BallType.Poison: [],
	BallType.Weakness: [],
}
@onready var num_balls: int = 0
@onready var max_num_balls: int = 50


func _ready() -> void:
	for type in SaveManager.save.balls:
		var num: int = SaveManager.save.balls[type]
		spawn_balls(type, num)


func spawn_balls(type: BallType, num: int) -> void:
	for i in num:
		spawn_ball(type)


func spawn_ball(type: BallType) -> void:
	var ball: Ball = BALL_SCENES[type].instantiate()
	ball.position = SPAWN_POINT
	add_child(ball)
	balls[type].append(ball)
	num_balls += 1
	ball_spawned.emit()
	save_balls(type)


func despawn_ball(type: BallType) -> void:
	if len(balls[type]) <= 0:
		return
	
	var ball: Ball = balls[type][-1]
	ball.queue_free()
	balls[type].remove_at(-1)
	num_balls -= 1
	ball_despawned.emit()
	save_balls(type)


func remaining_num_balls() -> int:
	return max(0, max_num_balls - num_balls)


func save_balls(type: BallType) -> void:
	SaveManager.save.balls[type] = len(balls[type])
	SaveManager.save_game()


func despawn_all() -> void:
	for ball_arr: Array[Ball] in balls.values():
		for ball: Ball in ball_arr:
			ball.queue_free()
			ball_despawned.emit()
	
	num_balls = 0
	
	save_balls(BallType.Basic)
	save_balls(BallType.Explosive)
	save_balls(BallType.Poison)
