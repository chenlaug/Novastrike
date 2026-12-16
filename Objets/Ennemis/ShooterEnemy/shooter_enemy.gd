extends Enemy
class_name ShooterEnemy

@onready var muzzle: Marker2D = $Muzzle
@onready var fire_cooldown: Timer = $fire_cooldown

@export var bullet_scene: PackedScene
@export var stop_y: int

var can_shoot: bool= true


func _move():
	if global_position.y <= stop_y:
		super()
	else:
		velocity = Vector2.ZERO
		shoot()
		
		
func shoot():
	if can_shoot:
		var b: Bullet = bullet_scene.instantiate()
		get_parent().add_child(b)
		b.global_position = muzzle.global_position
		can_shoot = false
		fire_cooldown.start()

func _on_fire_cooldown_timeout() -> void:
		can_shoot = true
