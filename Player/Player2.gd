extends CharacterBody2D

const SPEED = 160.0
const JUMP_VELOCITY = -300.0
const ACCELERATION = 400.0  # Kecepatan untuk meningkat
const DECELERATION = 800.0  # Kecepatan untuk berhenti
const MAX_SPEED = SPEED * 1.5  # Kecepatan maksimum 1.5 kali lebih cepat dari SPEED

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_direction = 1.0  

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("p2_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("p2_left", "p2_right")

	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * MAX_SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERATION * delta)

	if direction != 0:
		last_direction = direction

	update_animation(direction)
	move_and_slide()

func update_animation(direction: float) -> void:
	if is_on_floor():
		if direction != 0:
			if direction > 0:
				sprite.play("walkright")
			else:
				sprite.play("walkleft")
		else:
			if last_direction > 0:
				sprite.play("walkright")
			else:
				sprite.play("walkleft")
			sprite.frame = 0
			sprite.pause()
	else:
		sprite.play("jump")
