extends Weapon

var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var fist1: AnimatedSprite2D = $fist1
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	damage = 5
	attack_speed = 0.1
	durability = 25
	Manager.max_weapon_durability = durability

func attack():
	audio.play()
	
	if tween and tween.is_valid():
		tween.kill()
	
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
	
	tween = create_tween()
	tween.tween_property(fist1, "position", Vector2(300,0), attack_speed / 2)
	tween.tween_property(fist1, "position", Vector2.ZERO, attack_speed / 2)
