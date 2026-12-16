extends Area2D
class_name PowerUp

enum TYPE {
	TRIPLER_SHOOT,
	SHIELD,
	HEALTH
}
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@export var type: TYPE
@export var fall_speed: int = 150

func _ready() -> void:
	type = TYPE.values().pick_random()	
	
func _physics_process(delta: float) -> void:
	position.y += _move() * delta

func _move():
	return Vector2.DOWN.y * fall_speed

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
func _on_collected(body: Node2D) -> void:
	if body is Player:
		body.apply_power_up(type)
		queue_free()
		
func _draw() -> void:
	draw_circle(Vector2.ZERO,10,Color.WHITE,true)
