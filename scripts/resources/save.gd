extends Resource
class_name Save

@export var version_code: int = 0
@export var balls: Dictionary[BallManager.BallType, int] = {
	BallManager.BallType.Basic: 0,
	BallManager.BallType.Explosive: 0,
	BallManager.BallType.Poison: 0,
}
@export var shop_items: Dictionary[String, int] = {}
@export var coins: int = 0
@export var level: int = 0
@export var prestige_points: int = 0
