class_name Weapon
extends Node2D

var attack_speed: float
var damage: int
var durability: int

func attack():
	pass


































#extends CharacterBody2D
#
#const weapon_manager_script = preload("uid://oj0pcyoj4rxi")
#var instance = weapon_manager_script.new()
#@onready var sprite_bat: AnimatedSprite2D = $SpriteBat
#@onready var collision_bat: CollisionShape2D = $CollisionBat
#@onready var sprite_gun: Sprite2D = $SpriteGun
#@onready var bat_attack: Timer = $BatAttack
#@onready var collision_gun: CollisionShape2D = $CollisionGun
#
#
#func _physics_process(delta: float) -> void:
	#pass
	#
#
#func gamble_weapon():
	#if Input.is_action_just_pressed("gamble"):
		#instance.equip_weapon()
	#
##For the rotation
##func get_weapon_direction():
	##look_at(get_global_mouse_position())
	##rotation_degrees = wrap(rotation_degrees,0,360)
	##if rotation_degrees > 90 and rotation_degrees < 270:
		##scale.y = -1
	##else:
		##scale.y = 1
