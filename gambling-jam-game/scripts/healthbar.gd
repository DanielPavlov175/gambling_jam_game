extends Control
@onready var healthbar: ProgressBar = $VBoxContainer/ProgressBar
var PLAYER = preload("uid://dtwmscq2b34fp")
@onready var wave_label: Label = $VBoxContainer2/Label

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	healthbar.max_value = PLAYER.max_health
	healthbar.value = PLAYER.health
	wave_label.text = "Current wave: " + str(Manager.wave)
