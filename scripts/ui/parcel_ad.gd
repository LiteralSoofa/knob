extends Control
class_name ParcelAd


@onready var frame_0: TextureRect = %Frame0
@onready var frame_1: TextureRect = %Frame1
var flip: bool = false


func _ready() -> void:
	frame_1.modulate = Color.TRANSPARENT
	
	var tween := create_tween().set_loops()
	tween.tween_interval(5.0)
	tween.tween_callback(switch)


func switch() -> void:
	flip = not flip
	
	if flip:
		frame_0.modulate = Color.TRANSPARENT
		frame_1.modulate = Color.WHITE
	else:
		frame_1.modulate = Color.TRANSPARENT
		frame_0.modulate = Color.WHITE
