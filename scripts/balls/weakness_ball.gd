extends Ball
class_name WeaknessBall

const INITIAL_FACTOR := 1.1
const INITIAL_DURATION := 3.0


static var default_duration := INITIAL_DURATION
static var default_factor := INITIAL_FACTOR
static var stream : AudioStream = preload("res://assets/kenney_impact-sounds/Audio/footstep_carpet_004.ogg")
static var player : AudioStreamPlayer

var factor: float = 1.1
var duration: float = 1
var upg_factor: SI_WeaknessFactor
var upg_duration: SI_WeaknessDuration


func _init() -> void:
	if not player:
		player = AudioManager.create_player(stream)
	
	upg_factor = ShopManager.get_si_instance("Weakness Factor")
	upg_factor.bought.connect(on_factor_upgrade)
	
	upg_duration = ShopManager.get_si_instance("Weakness Duration")
	upg_duration.bought.connect(on_duration_upgrade)


	factor = default_factor
	duration = default_duration


func on_hit(brick: Brick) -> void:
	brick.set_damage_factor(factor, duration)
	player.play()


func on_factor_upgrade() -> void:
	default_factor = upg_factor.factor
	factor = default_factor


func on_duration_upgrade() -> void:
	default_duration = upg_duration.duration
	duration = default_duration
