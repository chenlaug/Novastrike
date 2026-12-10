extends Area2D
class_name HitboxComponent

signal hit()

@export var damage: int = 1

func _on_area_entered(_area: Area2D) -> void:
	hit.emit()
