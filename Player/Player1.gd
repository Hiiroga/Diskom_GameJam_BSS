extends CharacterBody2D

const SPEED = 160.0
const JUMP_VELOCITY = -300.0

@onready var own: AnimatedSprite2D = $Own
@onready var seen: AnimatedSprite2D = $Seen

var last_direction := "right"

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("p1_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("p1_left", "p1_right")
	velocity.x = direction * SPEED if direction else move_toward(velocity.x, 0, SPEED)

	if direction > 0:
		last_direction = "right"
	elif direction < 0:
		last_direction = "left"

	update_animation(direction)
	move_and_slide()

func update_animation(direction: float) -> void:
	if is_on_floor():
		if direction > 0:
			play_both("walkright")
		elif direction < 0:
			play_both("walkleft")
		else:
			if last_direction == "right":
				play_both("walkright")
			else:
				play_both("walkleft")
			set_frame_both(0)
			pause_both()
	else:
		play_both("jump")

func play_both(anim_name: String) -> void:
	own.play(anim_name)
	seen.play(anim_name)

func pause_both() -> void:
	own.pause()
	seen.pause()

func set_frame_both(frame: int) -> void:
	own.frame = frame
	seen.frame = frame
