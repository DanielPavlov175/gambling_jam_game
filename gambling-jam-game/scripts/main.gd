extends Node2D
@onready var spawner: Node2D = $spawner

signal spawn_enemies

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("new_wave"):
		next_wave()


func next_wave():
	Manager.wave += 1
	Manager.wave_points *= 1.5
	spawn_enemies.emit()
