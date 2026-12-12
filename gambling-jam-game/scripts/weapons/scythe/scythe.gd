extends Weapon

var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var scythe: Node2D = $Node2D

func _ready() -> void:
	damage = 20
	attack_speed = 0.7
	durability = 10

func attack():
	if tween and tween.is_valid():
		tween.kill()
	
	#Applies damage
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
			
	scythe.rotation_degrees = -180
	tween = create_tween()
	tween.tween_property(scythe, "rotation_degrees", 180, 0.4)
	tween.tween_property(scythe, "rotation_degrees", 0, 0.3)
