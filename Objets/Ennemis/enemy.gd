extends CharacterBody2D
class_name Enemy

@export var speed: float = 200
@export var score_value: int = 10
@export var drop_chance: int = 50
@export var power_up_scenes: PackedScene
@export var explosion_scene: PackedScene

signal killed(score:int)
signal escaped()
	
func _physics_process(_delta: float) -> void:
	_move()
	move_and_slide()

func _move():
	velocity = Vector2.DOWN * speed

func die():
	print("die")
	_try_drop_power_up()
	killed.emit(score_value)
	queue_free()

func _try_drop_power_up():
	var drop:int = randi_range(1, 100)
	if drop <= drop_chance:
		var powerUp: PowerUp = power_up_scenes.instantiate()
		get_parent().add_child(powerUp)
		powerUp.global_position = global_position
		
func _on_screen_exited():
	escaped.emit()
	queue_free()
	print("quitter")
