extends Weapon
#Animations need to be fixed
var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var bat: Node2D = $Node2D

func attack():
	if tween and tween.is_valid():
		tween.kill()
	
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)

	bat.rotation_degrees = -40
	tween = create_tween()
	tween.tween_property(bat, "rotation_degrees", 40, 0.2)
	tween.tween_property(bat, "rotation_degrees", 0, 0.2)
