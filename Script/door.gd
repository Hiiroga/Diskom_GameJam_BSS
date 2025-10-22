extends Area2D

@export var target_path: NodePath
@onready var target: Node2D = get_node(target_path)

@export var hud_path: NodePath
@onready var hud: Node = get_node(hud_path)

@export var required_key_id: int = 1  # ID kunci yang diperlukan

var isOverDoor := false
var isLocked := true
var playerAtDoor: Node2D = null

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player1":
		isOverDoor = true
		playerAtDoor = body

func _on_body_exited(body: Node2D) -> void:
	if body == playerAtDoor:
		isOverDoor = false
		playerAtDoor = null

func _on_near_door_body_entered(body: Node2D) -> void:
	if body.name == "Player1" and hud.has_key(required_key_id):
		$AnimatedSprite2D.play("closed")
		isLocked = false
		$SoundUnlock.play()

func _physics_process(delta: float) -> void:
	if isOverDoor and playerAtDoor != null and Input.is_action_just_pressed("p1_interact"):
		if not isLocked and hud.has_key(required_key_id):
			$AnimatedSprite2D.play("open")
			$SoundOpen.play()
			playerAtDoor.global_position = target.global_position
