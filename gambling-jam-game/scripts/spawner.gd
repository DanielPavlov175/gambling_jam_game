extends Node2D

@onready var time_between: Timer = $time_between_enemies
const ENEMY = preload("uid://dr71ty5bh01a8")
const FAST_ENEMY = preload("uid://ws3os62n2umm")
const TANK_ENEMY = preload("uid://dd1ahuim4d2pu")


var enemies_spawn: int
var fast_spawn: int
var tank_spawn: int
const enemy_cost = 40
const fast_cost = 50
const tank_cost = 100
var remaining_points: int

func _on_spawn_enemies() -> void:
	remaining_points = 0
	
	tank_spawn = randi_range(0, Manager.wave_points / tank_cost)
	print("Tanks: ", tank_spawn)
	remaining_points = Manager.wave_points - tank_spawn * tank_cost
	
	fast_spawn = randi_range(0, remaining_points / fast_cost)
	print("Fasts: ", fast_spawn)
	remaining_points -= fast_spawn * fast_cost
	
	enemies_spawn = randi_range(0, remaining_points / enemy_cost)
	print("Normal: ", enemies_spawn)
	
	Manager.enemy_count += enemies_spawn + fast_spawn + tank_spawn
	
	spawn(ENEMY, enemies_spawn)
	time_between.start()
	await time_between.timeout
	spawn(FAST_ENEMY, fast_spawn)
	time_between.start()
	await time_between.timeout
	spawn(TANK_ENEMY, tank_spawn)
	

func spawn(enemy_to_spawn, number):
	for i in number:
		var spawn_enemy = enemy_to_spawn.instantiate()
		add_child(spawn_enemy)
		time_between.start()
		await time_between.timeout
