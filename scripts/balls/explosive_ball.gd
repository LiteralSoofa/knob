extends Ball
class_name ExplosiveBall


const INITIAL_SPEED := 100
const INITIAL_DAMAGE := 1
const INITIAL_EXPLOSION_SCALE := 3.0
const EXPLOSION_SCENE := preload("res://scenes/balls/explosion.tscn")

static var default_speed := INITIAL_SPEED
static var default_damage := INITIAL_DAMAGE
static var default_explosion_scale := INITIAL_EXPLOSION_SCALE
static var stream : AudioStream = preload("res://assets/kenney_impact-sounds/Audio/impactPlate_light_000.ogg")
static var player : AudioStreamPlayer

var explosion_instance: Explosion = EXPLOSION_SCENE.instantiate()
var upg_size: SI_ExplosionSize
var upg_dmg: SI_ExplosionDamage


func _init() -> void:
	if not player:
		player = AudioManager.create_player(stream)
	
	upg_size = ShopManager.get_si_instance("Explosion Size")
	upg_size.bought.connect(on_size_upgrade)
	
	upg_dmg = ShopManager.get_si_instance("Explosion Damage")
	upg_dmg.bought.connect(on_damage_upgrade)
	
	speed = default_speed
	damage = default_damage
	explosion_instance.damage = default_damage
	explosion_instance.explosion_scale = default_explosion_scale * Vector2.ONE


func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE and explosion_instance:
		explosion_instance.queue_free()


func _ready() -> void:
	super._ready()
	get_parent().add_child.call_deferred(explosion_instance)


func on_hit(brick: Brick) -> void:
	if explosion_instance.is_exploding():
		return
	
	brick.hit(damage)
	player.play()
	explosion_instance.position = position
	await explosion_instance.explode()
	explosion_instance.position = Vector2.ZERO


func on_damage_upgrade() -> void:
	default_damage = upg_dmg.damage
	damage = default_damage
	explosion_instance.damage = default_damage


func on_size_upgrade() -> void:
	default_explosion_scale = INITIAL_EXPLOSION_SCALE * upg_size.scale_factor
	explosion_instance.explosion_scale = default_explosion_scale * Vector2.ONE
