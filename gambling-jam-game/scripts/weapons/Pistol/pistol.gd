extends Weapon

@onready var muzzle: Marker2D = $Muzzle
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	damage = 7
	attack_speed = 0.3
	durability = 10
	Manager.max_weapon_durability = durability

func attack():
	audio.play()
	var space_state = get_world_2d().direct_space_state
	var origin = muzzle.global_position
	var direction = (get_global_mouse_position() - origin).normalized()
	var end = origin + direction * weapon_range
	var querry = PhysicsRayQueryParameters2D.create(origin, end)
	var result = space_state.intersect_ray(querry)
	
	if not result.is_empty():
		var hit_object = result.collider
		if hit_object.is_in_group("enemies"):
			hit_object.take_damage(damage)
