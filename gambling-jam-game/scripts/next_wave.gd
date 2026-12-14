extends Control
@onready var next_wave: Control = $"."

func _process(_delta: float) -> void:
	if Manager.enemy_count != 0:
		next_wave.visible = false
	else:
		next_wave.visible = true
