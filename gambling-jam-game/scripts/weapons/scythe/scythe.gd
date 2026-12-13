extends Weapon

var tween: Tween
@onready var attack_area: Area2D = $AttackArea
@onready var scythe: Node2D = $Node2D
var PLAYER = preload("uid://dtwmscq2b34fp")
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	damage = 20
	attack_speed = 0.9
	durability = 3
	Manager.max_weapon_durability = durability

func attack():
	audio.play()
	
	if tween and tween.is_valid():
		tween.kill()
	
	#Applies damage
	for enemy in attack_area.get_overlapping_bodies():
		if enemy.is_in_group("enemies"):
			enemy.take_damage(damage)
			PLAYER.health += 3
			
	scythe.rotation_degrees = -180
	tween = create_tween()
	tween.tween_property(scythe, "rotation_degrees", 180, attack_speed / 2)
	tween.tween_property(scythe, "rotation_degrees", 0, attack_speed / 2)
