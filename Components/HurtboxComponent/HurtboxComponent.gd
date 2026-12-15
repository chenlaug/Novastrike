extends Area2D
class_name HurtboxComponent

@export var health: HealthComponent
var is_active: bool = true: 
	set = set_is_active, 
	get = get_is_active
	
signal hurt

func receive_hit(damage: int) -> void:
	if is_active:
		health.take_damage(damage)
		hurt.emit()

func _on_area_entered(area: Area2D) -> void:
	if area is HitboxComponent:
		receive_hit(area.damage)

#region settet/getter
func set_is_active(value: bool) -> void:
	is_active = value

func get_is_active() -> bool:
	return is_active
#endregion
