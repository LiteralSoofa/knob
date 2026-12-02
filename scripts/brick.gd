extends StaticBody2D
class_name Brick


@export var hp: int = 30
@export var color_divider_num: float = 20

@onready var hp_label: Label = %HPLabel
@onready var sprite: Sprite2D = %Sprite
@onready var poison: Poison = %Poison
@onready var damage_factor: float = 1
@onready var damage_factor_duration: float = 0
@onready var sprite_weak: Sprite2D = %WeakSprite

signal on_death


func _ready() -> void:
	set_hp(hp)


func _process(delta: float) -> void:
	damage_factor_duration -= delta
	
	if damage_factor_duration <= 0:
		damage_factor = 1
		sprite_weak.hide()


func hit(dmg: int) -> void:
	if is_queued_for_deletion():
		return
	
	dmg = ceili(dmg * damage_factor)
	
	ShopManager.coins += min(hp, dmg)
	set_hp(hp - dmg)
	
	if hp <= 0:
		on_death.emit()
		queue_free()


func set_hp(value: int) -> void:
	hp = value
	hp_label.text = str(hp)
	hp_label.add_theme_font_size_override("font_size", 18 - len(str(hp)))
	sprite.self_modulate = Color.from_hsv(fmod(hp / color_divider_num, 1), 1, .8)


func set_damage_factor(factor: float, duration: float) -> void:
	if factor < damage_factor:
		return
	
	damage_factor = factor
	damage_factor_duration = duration
	sprite_weak.show()
