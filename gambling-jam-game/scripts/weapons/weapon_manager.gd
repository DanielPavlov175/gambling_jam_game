extends Node

@onready var weapon_anchor: Marker2D = $"../WeaponAnchor"
@export var weapon_pool: Array[PackedScene]
var available_weapons: Array[PackedScene] = []
var current_weapon: Weapon

func _ready() -> void:
	switch_weapon()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		attack()


func reset_weapon_pool():
	available_weapons = weapon_pool.duplicate()
	available_weapons.shuffle()

func switch_weapon():
	if available_weapons.is_empty():
		reset_weapon_pool()
	
	print(weapon_pool)
	print(available_weapons)
	var weapon_scene: PackedScene = available_weapons.pop_back()
	print(weapon_scene)
	current_weapon = weapon_scene.instantiate() as Weapon
	weapon_anchor.add_child(current_weapon)
	
func attack():
	if current_weapon:
		current_weapon.attack()
