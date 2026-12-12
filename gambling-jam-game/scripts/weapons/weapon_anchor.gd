extends Marker2D

func _physics_process(_delta: float) -> void:
	get_weapon_direction()
	
func get_weapon_direction():
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
