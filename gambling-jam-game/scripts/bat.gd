extends Weapon
#Animations need to be fixed
#var tween = create_tween()
@onready var bat_animation: AnimatedSprite2D = $BatAnimation
@onready var attack_area: Area2D = $AttackArea

func attack():
	#tween.tween_property(bat_animation, "rotation_degrees", 30.0, 0.3)
	#tween.tween_property(bat_animation, "rotation_degrees", -30.0, 0.3)
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
