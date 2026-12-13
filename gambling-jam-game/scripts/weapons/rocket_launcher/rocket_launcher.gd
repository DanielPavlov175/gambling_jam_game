extends Weapon

@onready var muzzle: Marker2D = $Muzzle
const PROJECTILE = preload("uid://kvgmymf6ucwn")
var projectile: Projectile

func _ready() -> void:
	damage = 70
	attack_speed = 0.7
	durability = 300000
	Manager.max_weapon_durability = durability

func attack():
	projectile = PROJECTILE.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = muzzle.global_position
	var direction = (get_global_mouse_position() - get_parent().global_position).normalized()
	projectile.setup(direction, damage)
	projectile.look_at(get_global_mouse_position())
