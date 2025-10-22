extends Area2D

@export var hud_path: NodePath
@export var key_id := 1
@export var pickup_by_player_name: String = "Player2"

@onready var hud: Node = get_node(hud_path)
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	if key_id == 0:
		set_collision_mask_value(1, true)
		set_collision_mask_value(2, false)
		animated_sprite.play("wave")
	else:
		set_collision_mask_value(0, true)

func _on_body_entered(body: Node2D) -> void:
	if body.name != pickup_by_player_name:
		return

	visible = false
	set_collision_mask_value(0, false)
	$SoundKey.play()

	hud.add_key(key_id)

	var key_icon_path := "Key" + str(key_id)
	if hud.has_node(key_icon_path):
		var key_icon = hud.get_node(key_icon_path) as TextureRect
		if key_icon:
			if key_id == 0:
				key_icon.texture = load("res://Asset/hudKey_blue.png")
			else:
				key_icon.texture = load("res://Asset/hudKey_yellow.png")


func _on_sound_key_finished() -> void:
	queue_free()
