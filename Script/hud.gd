extends CanvasLayer

var keys_collected: Array[int] = []

func add_key(key_id: int) -> void:
	if key_id not in keys_collected:
		keys_collected.append(key_id)
		print("Key collected:", key_id)

func has_key(key_id: int) -> bool:
	return key_id in keys_collected
