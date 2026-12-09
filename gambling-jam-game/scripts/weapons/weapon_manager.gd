extends Node
#class_name WeaponManager
#
#@export var weapons: Array[WeaponData] = []
#
#var current_weapon: WeaponData = null
#var current_durability: int = 0
#var pool_of_weapons: Array[WeaponData] = []
#
#
#func _ready() -> void:
#	create_pool()
#	equip_weapon()
#
#func create_pool():
#	pool_of_weapons = weapons.duplicate()
#	pool_of_weapons.shuffle()
#
#func equip_weapon():
#	if pool_of_weapons.is_empty():
#		create_pool()
#	current_weapon = pool_of_weapons.pop_back()
#
#func use_weapon(current_durability):
#	current_durability -= 1
#	if current_durability == 0:
#		equip_weapon()
