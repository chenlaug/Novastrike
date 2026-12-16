extends Node2D
class_name Bullet

@export var data: BulletData
var direction : Vector2

func _ready() -> void:
	direction = data.direction
	
func _physics_process(delta: float) -> void:
	_move(delta)

func _move(delta: float) -> void:
	global_position += data.direction * data.speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_hitbox_component_hit(area: Area2D) -> void:
	print(area.name)
