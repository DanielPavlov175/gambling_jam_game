extends Node2D
@onready var spawner: Node2D = $spawner
var PLAYER = preload("uid://dtwmscq2b34fp")

signal spawn_enemies

func _ready() -> void:
	Manager.enemy_count = 0
	Manager.wave = 0
	Manager.wave_points = 40


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Manager.enemy_count == 0:
		before_wave()

func next_wave():
	Manager.wave += 1
	Manager.wave_points *= 1.4
	PLAYER.health += 10
	print("WAVE ", Manager.wave)
	print(Manager.wave_points)
	spawn_enemies.emit()

func before_wave():
	if Input.is_action_just_pressed("new_wave"):
		next_wave()
	#spawn item or smt
	
