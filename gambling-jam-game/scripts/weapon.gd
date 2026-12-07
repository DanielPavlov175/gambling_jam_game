extends CharacterBody2D

@onready var sprite_bat: AnimatedSprite2D = $SpriteBat
@onready var collision_bat: CollisionShape2D = $CollisionBat
@onready var sprite_gun: Sprite2D = $SpriteGun
@onready var bat_attack: Timer = $BatAttack
@onready var collision_gun: CollisionShape2D = $CollisionGun


func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
	
	sprite_bat.visible = false
	collision_bat.disabled = true
	sprite_gun.visible = false
	collision_gun.disabled = true
	
	match Manager.current_weapon:
		Manager.weapons.bat:
			sprite_bat.visible = true
			if Input.is_action_just_pressed("attack"):
				collision_bat.disabled = false
				bat_attack.start()
				sprite_bat.play("attack")
			if bat_attack.is_stopped():
				sprite_bat.play("idle")
				collision_bat.disabled = true
		Manager.weapons.gun:
			sprite_gun.visible = true
			if Input.is_action_just_pressed("attack"):
				collision_gun.disabled = false
	
	if Input.is_action_just_pressed("gamble"):
		Manager.current_weapon = randi_range(Manager.weapons.bat,Manager.weapons.gun)
