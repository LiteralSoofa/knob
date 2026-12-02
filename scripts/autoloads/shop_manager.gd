extends Node

const PRESTIGE_INTERVAL: int = 10

signal coins_changed(new_value: int)
signal prestige_points_changed(new_value: int)



var shop_items: Array[ShopItem] = [
	SI_BuyBasicBall.new(),
	SI_BuyExplosiveBall.new(),
	SI_BuyPoisonBall.new(),
	SI_BuyWeaknessBall.new(),
	SI_SellBasicBall.new(),
	SI_SellExplosiveBall.new(),
	SI_SellPoisonBall.new(),
	SI_SellWeaknessBall.new(),
	SI_BasicBallDamage.new(),
	SI_BasicBallSpeed.new(),
	SI_ExplosionDamage.new(),
	SI_ExplosionSize.new(),
	SI_PoisonDPS.new(),
	SI_PoisonDuration.new(),
	SI_WeaknessDuration.new(),
	SI_WeaknessFactor.new(),
	SI_MaxNumOfBalls.new(),
]

var coins: int:
	set(value):
		coins = value
		coins_changed.emit(value)
		SaveManager.save.coins = coins
		SaveManager.save_game()

var prestige_points: int = 0:
	set(value):
		prestige_points = value
		prestige_points_changed.emit(value)


func _ready() -> void:
	coins = SaveManager.save.coins
	prestige_points = SaveManager.save.prestige_points
	
	for si in shop_items:
		si.load_from_save()
		si.bought.emit()


func buy(si_name: String) -> void:
	var ins := get_si_instance(si_name)
	ins.bought.emit()


func get_si_instance(si_name: String) -> ShopItem:
	for si in shop_items:
		if si.name == si_name:
			return si
	
	return null


func calculate_prestige_points(level: int) -> int:
	return level / PRESTIGE_INTERVAL


func apply_prestige() -> void:
	prestige_points += calculate_prestige_points(Game.instance.current_level)
	coins = 0
	BallManager.despawn_all()
	for si in shop_items:
		si.reset()
	
	
