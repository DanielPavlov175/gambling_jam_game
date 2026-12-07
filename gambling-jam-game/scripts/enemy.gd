extends CharacterBody2D

var speed = 200
var player: CharacterBody2D

func _on_detection_area_body_entered(player_body: CharacterBody2D) -> void:
	player = player_body
	print("player has entered")

func _on_detection_area_body_exited(player_body: CharacterBody2D) -> void:
	if player_body == player:
		player = null
		print("player has exited")
	
func _physics_process(delta: float) -> void:
	if player:
		var direction= (player.global_position - global_position).normalized()
		velocity = direction*speed
	else:
		velocity = Vector2.ZERO
	
	gravity(delta)
	move_and_slide()

func gravity(delta: float):
	if not is_on_floor():
		velocity += Vector2(0, 40000) * delta
