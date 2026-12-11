extends Control
@onready var pause_menu: Control = $"."

var paused = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	
	pause_menu.visible = paused
	
	if Input.is_action_just_pressed("pause"):
		toggle_pause()

func toggle_pause():
	paused = !paused
	get_tree().paused = paused

func _on_resume_pressed() -> void:
	get_tree().paused = false
	paused = !paused

func _on_exit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
