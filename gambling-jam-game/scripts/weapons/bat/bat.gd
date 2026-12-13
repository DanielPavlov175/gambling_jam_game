extends Weapon

var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var bat: Node2D = $Node2D
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

#Weapon stats
func _ready() -> void:
	damage = 10
	attack_speed = 0.5
	durability = 10
	Manager.max_weapon_durability = durability

func attack():
	audio.play()
	
	if tween and tween.is_valid():
		tween.kill()
	
	#Applies damage
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)

	bat.rotation_degrees = -40
	tween = create_tween()
	tween.tween_property(bat, "rotation_degrees", 40, attack_speed / 2)
	tween.tween_property(bat, "rotation_degrees", 0, attack_speed / 2)
