extends Weapon

@onready var attack_area: Area2D = $AttackArea

func attack():
	#Applies damage
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
