extends Weapon

var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var fist1: AnimatedSprite2D = $fist1
@onready var fist2: AnimatedSprite2D = $fist2

func _ready() -> void:
	damage = 5
	attack_speed = 0.1
	durability = 10

func attack():
	if tween and tween.is_valid():
		tween.kill()
	
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
	
	tween = create_tween()
	tween.tween_property(fist1, "position", Vector2(300,0), 0.1)
	tween.tween_property(fist1, "position", Vector2.ZERO, 0.1)
	tween.tween_property(fist2, "position", Vector2(300,0), 0.1)
	tween.tween_property(fist2, "position", Vector2.ZERO, 0.1)
