extends Node2D
const ENEMY = preload("uid://dr71ty5bh01a8")
@onready var time_between: Timer = $time_between_enemies

var enemies_to_spawn: int
const example_enemy_cost = 20

func _on_spawn_enemies() -> void:
	enemies_to_spawn = Manager.wave_points / example_enemy_cost
	Manager.enemy_count = enemies_to_spawn
	for i in enemies_to_spawn:
		var spawn_enemy = ENEMY.instantiate()
		add_child(spawn_enemy)
		time_between.start()
		await time_between.timeout
	
