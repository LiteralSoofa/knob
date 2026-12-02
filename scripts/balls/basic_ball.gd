extends Ball
class_name BasicBall


const INITIAL_SPEED := 100
const INITIAL_DAMAGE := 1

static var default_speed := INITIAL_SPEED
static var default_damage := INITIAL_DAMAGE
static var stream : AudioStream = preload("res://assets/kenney_digital-audio/Audio/phaserUp5.ogg")
static var player : AudioStreamPlayer

var upg_speed: SI_BasicBallSpeed
var upg_damage: SI_BasicBallDamage


func _init() -> void:
	if not player:
		player = AudioManager.create_player(stream)

	upg_speed = ShopManager.get_si_instance("Basic Ball Speed")
	upg_speed.bought.connect(on_speed_upgrade)
	
	upg_damage = ShopManager.get_si_instance("Basic Ball Damage")
	upg_damage.bought.connect(on_damage_upgrade)
	
	speed = default_speed
	damage = default_damage


func on_speed_upgrade() -> void:
	default_speed = int(INITIAL_SPEED * upg_speed.speed_factor)
	speed = default_speed


func on_hit(brick: Brick) -> void:
	brick.hit(damage)
	player.play()


func on_damage_upgrade() -> void:
	default_damage = upg_damage.damage
	damage = default_damage
