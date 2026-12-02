extends Node2D
class_name Level

@export var level: int = 1
var num_of_bricks: int = 0

func _ready() -> void:
	for child in get_children():
		if child is Brick:
			num_of_bricks += 1
			child.on_death.connect(on_brick_death)
			child.set_hp(level + 1)


func on_brick_death() -> void:
	if is_queued_for_deletion():
		return
	
	num_of_bricks -= 1
	if num_of_bricks <= 0:
		Events.level_ended.emit(self)
		queue_free()
