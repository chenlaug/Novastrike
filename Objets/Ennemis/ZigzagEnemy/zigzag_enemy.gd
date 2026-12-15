extends Enemy
class_name ZigzagEnemy

@export var frequency: float  = 2.5
@export var amplitude: int = 160
var time: float = 0

func _ready() -> void:
	time = randf_range(0,100)

func _move():
	super()
	time += get_physics_process_delta_time()
	velocity.x = sin(time * frequency) * amplitude
