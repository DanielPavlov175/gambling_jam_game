extends Node2D
@onready var spawner: Node2D = $spawner

signal spawn_enemies

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Manager.enemy_count == 0:
		next_wave()


func next_wave():
	Manager.wave += 1
	Manager.wave_points *= 1.5
	print("WAVE ", Manager.wave)
	spawn_enemies.emit()
