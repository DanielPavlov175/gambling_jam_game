extends CharacterBody2D

@onready var damage_timer: Timer = $Timer
@onready var hitbox: Area2D = $Hitbox

@export var enemy_data: EnemyData
var speed: int
var health: int
var damage: int
var player: CharacterBody2D

func _ready() -> void:
	add_to_group("enemies")
	enemy_data.move_speed = 75
	enemy_data.max_health = 150
	enemy_data.contact_damage = 25
	speed = enemy_data.move_speed
	health = enemy_data.max_health
	damage = enemy_data.contact_damage

func _physics_process(delta: float) -> void:
	missing_enemy_data()
	chase_player()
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

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.take_damage(damage)
		damage_timer.start()
		
func _on_timer_timeout() -> void:
	for body in hitbox.get_overlapping_bodies():
		if body.has_method("take_damage"):
			body.take_damage(damage)

func _on_hitbox_body_exited(_body: Node2D) -> void:
	if hitbox.get_overlapping_bodies().is_empty():
		damage_timer.stop()

func take_damage(incoming_damage:int):
	health -= incoming_damage
	if health <= 0:
		die()
	print(health)

func die():
	Manager.enemy_count -= 1
	queue_free()
