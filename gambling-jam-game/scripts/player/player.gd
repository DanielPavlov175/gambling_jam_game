extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const ACCEL = 2000
const DASH_SPEED = 1500
const DASH_FRICTION = 10000
@onready var dash_cooldown: Timer = $DashCooldown

func _physics_process(delta: float) -> void:
	gravity(delta)
	jump()
	move(delta)
	dash(delta)

	move_and_slide()

func gravity(delta: float):
	if not is_on_floor():
		velocity += get_gravity() * delta

func jump():
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func move(delta: float):
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = move_toward(velocity.x, direction*SPEED, ACCEL*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, ACCEL*delta)

func dash(delta: float):
	if Input.is_action_just_pressed("dash") and dash_cooldown.is_stopped():
		var direction := Input.get_axis("left", "right")
		dash_cooldown.start()
		if direction:
			velocity.x = direction*DASH_SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, DASH_FRICTION*delta)
		
		
	
