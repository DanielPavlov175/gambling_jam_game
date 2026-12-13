extends CharacterBody2D

var PLAYER = preload("uid://dtwmscq2b34fp")

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const ACCEL = 2000
const DASH_SPEED = 1500
const DASH_FRICTION = 10000
var invulnerable: bool
signal dashing
signal not_dashing


@onready var i_seconds: Timer = $i_seconds
@onready var dash_cooldown: Timer = $DashCooldown
@onready var hurt_audio: AudioStreamPlayer2D = $hurtAudio
@onready var dash_audio: AudioStreamPlayer2D = $dashAudio
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


const DEFAULT_MAX_HEALTH = 100
const DEFAULT_HEALTH = 100
const DEFAULT_ATTACK_SPEED = 1
const DEFAULT_DAMAGE = 1
const DEFAULT_CRIT = 0

func _ready() -> void:
	add_to_group("player")
	PLAYER.max_health = DEFAULT_MAX_HEALTH
	PLAYER.health = DEFAULT_HEALTH
	PLAYER.attack_speed = DEFAULT_ATTACK_SPEED
	PLAYER.damage = DEFAULT_DAMAGE
	PLAYER.crit = DEFAULT_CRIT
	Engine.time_scale = 1

func _physics_process(delta: float) -> void:
	max_health()
	gravity(delta)
	jump()
	move(delta)
	dash(delta)
	death()
	if Input.is_action_just_pressed("kill"):
		PLAYER.health = 0
	if invulnerable == true:
		sprite.play("dash")
	move_and_slide()

func gravity(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta

func jump():
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func move(delta: float):
	var direction := Input.get_axis("left", "right")
	
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true
	
	if direction:
		velocity.x = move_toward(velocity.x, direction*SPEED, ACCEL*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, ACCEL*delta)
		
	if direction == 0:
		sprite.play("idle")
	else:
		sprite.play("move")

func dash(delta: float):
	if Input.is_action_just_pressed("dash") and dash_cooldown.is_stopped():
		var direction := Input.get_axis("left", "right")
		dash_audio.play()
		dashing.emit()
		dash_cooldown.start()
		if direction:
			velocity.x = direction*DASH_SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, DASH_FRICTION*delta)
		invulnerable = true
		i_seconds.start()
		
func _on_i_seconds_timeout() -> void:
	invulnerable = false
	not_dashing.emit()
		
func death():
	if PLAYER.health <= 0:
		Manager.died = true
		Engine.time_scale = 0

func take_damage(amount: int):
	if invulnerable == false:
		PLAYER.health -= amount
		hurt_audio.play()
		
func max_health():
	if PLAYER.health > PLAYER.max_health:
		PLAYER.health = PLAYER.max_health
