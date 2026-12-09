extends CharacterBody2D

@export var enemy_data: EnemyData
var speed: int
var health: int
var player: CharacterBody2D

func _ready() -> void:
	speed = enemy_data.move_speed
	health = enemy_data.max_health

func _physics_process(delta: float) -> void:
<<<<<<< Updated upstream
	missing_enemy_data()
	chase_player()
=======
	if !enemy_data:
		push_warning("missing enemydata resource")
	
	if player:
		var direction= (player.global_position - global_position).normalized()
		velocity.x = direction.x*speed
	else:
		velocity.x = 0
	
>>>>>>> Stashed changes
	gravity(delta)
	move_and_slide()

func _on_detection_area_body_entered(player_body: CharacterBody2D) -> void:
	player = player_body
	print("player has entered")

func _on_detection_area_body_exited(player_body: CharacterBody2D) -> void:
	if player_body == player:
		player = null
		print("player has exited")

func chase_player():
	if player:
		var direction= (player.global_position - global_position).normalized()
		velocity.x = direction.x*speed
	else:
		velocity.x = 0

func missing_enemy_data():
	if !enemy_data:
		push_warning("missing enemydata resource")

func gravity(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta
