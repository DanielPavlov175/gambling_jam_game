extends Area2D
class_name Projectile

var damage: int
var speed: int = 1000
var direction: Vector2

func setup(new_direction: Vector2, new_damage: int) -> void:
	direction = new_direction.normalized()
	damage = new_damage

func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	

func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
