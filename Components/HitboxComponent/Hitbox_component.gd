extends Area2D
class_name HitboxComponent

signal hit(area: Area2D)

@export var damage: int = 1

func _on_area_entered(_area: Area2D) -> void:
	hit.emit(_area)
