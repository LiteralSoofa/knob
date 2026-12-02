@abstract
extends RigidBody2D
class_name Ball

var speed: float = 300
var damage: int = 1

@abstract func on_hit(brick: Brick) -> void

func _ready() -> void:
	linear_velocity = Vector2(randf() -.5, randf() -.5).normalized() * speed


func _on_body_entered(body: Node) -> void:
	if body is Brick:
		on_hit(body)


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length_squared() > 0.0:
		state.linear_velocity = state.linear_velocity.normalized() * speed
