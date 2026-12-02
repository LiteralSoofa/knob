extends Sprite2D
class_name Poison

const DAMAGE := 1

@onready var dmg_per_sec: float = 1.0
@onready var duration: float = 0
@onready var time_passed_interval: float = 1
@onready var time_passed_duration: float = 1
@onready var parent_brick: Brick = get_parent() as Brick
@onready var anim: RotationAnimator2D = %RotationAnimator2D

func _ready() -> void:
	disable()
	

func _process(delta: float) -> void:
	time_passed_interval += delta
	if time_passed_interval >= 1.0 / dmg_per_sec:
		parent_brick.hit(DAMAGE)
		time_passed_interval = 0
	
	time_passed_duration += delta
	if time_passed_duration >= duration:
		disable()


func renew(ball: PoisonBall) -> void:
	dmg_per_sec = ball.dps
	duration = ball.duration
	time_passed_duration = 0
	enable()


func disable() -> void:
	if not is_processing():
		return
	
	set_process(false)
	modulate = Color.TRANSPARENT
	anim.stop_animation()


func enable() -> void:
	if is_processing():
		return
	
	set_process(true)
	modulate = Color.WHITE
	anim.play_animation()
