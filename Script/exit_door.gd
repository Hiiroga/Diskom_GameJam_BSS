extends Area2D

@export var hud_path: NodePath
@onready var hud: Node = get_node(hud_path)

var required_key_id: int = 0

var isOverDoor := false
var isLocked := true
var playerAtDoor: Node2D = null

@onready var seen_sprite: AnimatedSprite2D = $Seen
@onready var own_sprite: AnimatedSprite2D = $Own

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player2":
		isOverDoor = true
		playerAtDoor = body

func _on_body_exited(body: Node2D) -> void:
	if body == playerAtDoor:
		isOverDoor = false
		playerAtDoor = null

func _on_near_door_body_entered(body: Node2D) -> void:
	if body.name == "Player2" and hud.has_key(required_key_id):
		seen_sprite.play("closed")
		own_sprite.play("closed")
		isLocked = false
		$SoundUnlock.play()

func _physics_process(delta: float) -> void:
	if isOverDoor and playerAtDoor != null and Input.is_action_just_pressed("p2_interact"):
		if not isLocked and hud.has_key(required_key_id):
			seen_sprite.play("open")
			own_sprite.play("open")
			$SoundOpen.play()
			get_tree().change_scene_to_file("res://Scene/Viewport1.tscn")
