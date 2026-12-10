extends Node2D
class_name HealthComponent

@export var Max_Health: int = 3
var shield: bool = false:
	set = set_shield, 
	get = get_shield

signal died
signal health_changed(newLives: int)

var isDead: bool = false
var current_health: int:
	set(value):
		current_health = clamp(value,0,Max_Health)
		health_changed.emit(current_health)
		is_dead()
	get: return current_health

func _ready() -> void:
	current_health = Max_Health

func take_damage(damage: int) -> void:
	if shield:
		set_shield(false)
	else:
		current_health -= damage

func heal(amount: int) -> void:
	current_health += amount

func is_dead() -> void:
	if current_health <= 0 and not isDead:
		isDead = true
		died.emit()

#region settet/getter
func set_shield(newBool: bool) -> void:
	shield = newBool

func get_shield() -> bool:
	return shield
#endregion
