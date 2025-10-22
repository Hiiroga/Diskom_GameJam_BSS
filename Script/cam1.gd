extends Camera2D

@export var follow_speed: float = 5.0
@export var offset_y: float = -50.0

var target: Node2D

func _ready() -> void:
	var parent = get_parent()
	for sibling in parent.get_children():
		if sibling.name.begins_with("Level"):
			var player = sibling.get_node_or_null("Player1")
			if player:
				target = player
				break

func _process(delta: float) -> void:
	if target:
		var target_position = target.global_position
		target_position.y += offset_y
		global_position = lerp(global_position, target_position, follow_speed * delta)
