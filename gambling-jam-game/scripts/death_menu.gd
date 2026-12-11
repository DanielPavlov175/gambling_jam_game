extends Control
@onready var death_menu: Control = $"."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	death_menu.visible = Manager.died


func _on_restart_pressed() -> void:
	Manager.died = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	Manager.died = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
