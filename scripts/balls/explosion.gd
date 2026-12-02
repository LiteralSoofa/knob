extends Area2D
class_name Explosion


@onready var anim_scale: ScaleAnimator2D = %ScaleAnimator2D
@onready var anim_modulate: ModulateAnimator2D = %ModulateAnimator2D

var damage: int = 0
var explosion_scale: Vector2 = Vector2.ZERO



func explode() -> void:
	anim_modulate.play_animation()
	anim_scale.scale_after = explosion_scale
	await anim_scale.play_animation()
	scale = Vector2.ZERO


func _on_body_entered(body: Node2D) -> void:
	if body is Brick:
		body.hit(damage)

func is_exploding() -> bool:
	return anim_scale.is_playing
