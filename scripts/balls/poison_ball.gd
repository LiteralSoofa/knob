extends Ball
class_name PoisonBall


const INITIAL_DPS := 1.0
const INITIAL_DURATION := 1.0

static var default_duration := INITIAL_DURATION
static var default_dps := INITIAL_DPS
static var stream : AudioStream = preload("res://assets/kenney_impact-sounds/Audio/footstep_carpet_004.ogg")
static var player : AudioStreamPlayer

var dps: float = 1.0
var duration: float = 3
var upg_dps: SI_PoisonDPS
var upg_duration: SI_PoisonDuration


func _init() -> void:
	if not player:
		player = AudioManager.create_player(stream)
	
	upg_dps = ShopManager.get_si_instance("Poison DPS")
	upg_dps.bought.connect(on_damage_upgrade)
	
	upg_duration = ShopManager.get_si_instance("Poison Duration")
	upg_duration.bought.connect(on_duration_upgrade)


	dps = default_dps
	duration = default_duration


func on_hit(brick: Brick) -> void:
	brick.poison.renew(self)
	player.play()

func on_damage_upgrade() -> void:
	default_dps = upg_dps.dps
	dps = default_dps


func on_duration_upgrade() -> void:
	default_duration = upg_duration.duration
	duration = default_duration
