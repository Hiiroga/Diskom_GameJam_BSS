extends Node2D

func _ready():
	var blind_tilemap := $Blind
	var duplicated := blind_tilemap.duplicate()
	duplicated.name = "Deaf"

	add_child(duplicated)
	duplicated.owner = self

	duplicated.visibility_layer = 2
	duplicated.light_mask = 1 | 2
	

	var material := CanvasItemMaterial.new()
	material.light_mode = CanvasItemMaterial.LIGHT_MODE_LIGHT_ONLY
	duplicated.material = material
