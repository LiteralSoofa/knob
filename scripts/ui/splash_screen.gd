extends CanvasLayer
class_name SplashScreen

const SUSHI_SOUNDS := [
	preload("res://assets/splash-screen/sushi/meow-0.wav"),
	preload("res://assets/splash-screen/sushi/meow-1.wav"),
	preload("res://assets/splash-screen/sushi/meow-2.wav"),
	preload("res://assets/splash-screen/sushi/meow-3.wav"),
	preload("res://assets/splash-screen/sushi/meow-4.wav"),
	preload("res://assets/splash-screen/sushi/meow-5.wav"),
	preload("res://assets/splash-screen/sushi/meow-6.wav"),
	preload("res://assets/splash-screen/sushi/meow-7.wav"),
	preload("res://assets/splash-screen/sushi/meow-8.wav"),
	preload("res://assets/splash-screen/sushi/meow-9.wav"),
]

@onready var player: AudioStreamPlayer = %AudioStreamPlayer


func _ready() -> void:
	visible = true
	player.stream = SUSHI_SOUNDS.pick_random()
	player.play()
	await get_tree().create_timer(1).timeout
	queue_free()
