extends Node

@onready var weapon_anchor: Marker2D = $"../WeaponAnchor"
@export var weapon_pool: Array[PackedScene]
var available_weapons: Array[PackedScene] = []
var current_weapon: Weapon
var dashing: bool
@onready var attack_timer: Timer = $AttackTimer

func _ready() -> void:
	switch_weapon()
	Manager.weapon_durability = current_weapon.durability

func _physics_process(_delta: float) -> void:
	attack_timer.wait_time = current_weapon.attack_speed
	if Input.is_action_pressed("attack") and attack_timer.is_stopped() and dashing == false:
		attack()
		attack_timer.start()
	print(current_weapon.durability)


func reset_weapon_pool():
	available_weapons = weapon_pool.duplicate()
	available_weapons.shuffle()

func switch_weapon():
	if current_weapon:
		current_weapon.queue_free()
	if available_weapons.is_empty():
		reset_weapon_pool()
	
	var weapon_scene: PackedScene = available_weapons.pop_back()
	current_weapon = weapon_scene.instantiate() as Weapon
	weapon_anchor.add_child(current_weapon)
	
func attack():
	if current_weapon:
		current_weapon.attack()
		current_weapon.durability -= 1
		Manager.weapon_durability = current_weapon.durability
		if current_weapon.durability < 0:
			switch_weapon()


func _on_player_dashing() -> void:
	dashing = true


func _on_player_not_dashing() -> void:
	dashing = false
