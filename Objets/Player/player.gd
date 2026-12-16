extends CharacterBody2D
class_name Player

enum Weapon_Mode {
	NORMAL,
	TRIPLE
}

@export var speed: float = 400
@export var bullet_scene: PackedScene 

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var fire_cooldown: Timer = $ListTimer/fire_cooldown
@onready var invincibility_duration: Timer = $ListTimer/invincibility_duration
@onready var hurtbox_component: HurtboxComponent = $hurtbox_component
@onready var health_component: HealthComponent = $HealthComponent

var can_shoot: bool = true
var weapon_mode: Weapon_Mode = Weapon_Mode.NORMAL
var has_shield: bool = false
var is_invincible: bool = false

func _process(_delta: float) -> void:
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot()

func _physics_process(_delta: float) -> void:
	_move()
	move_and_slide()
	_clamp_to_screen()

func _move():
	var dir:Vector2 = Input.get_vector("left","right","up","down")
	velocity = dir * speed 

func _clamp_to_screen() -> void:
	var view: Rect2 = get_viewport_rect()
	var half: Vector2 = collision_shape_2d.shape.size / 2
	var min_pos: Vector2 = view.position + half
	var max_pos: Vector2 = view.end - half
	global_position = global_position.clamp(min_pos, max_pos)
	
func shoot():
	var b:Bullet = bullet_scene.instantiate()
	get_parent().add_child(b)
	if not weapon_mode == Weapon_Mode.TRIPLE:
		b.global_position = global_position
		can_shoot= false
		fire_cooldown.start()
	else:
		pass

func _on_hurt():
	start_invincibility()

func start_invincibility():
	hurtbox_component.set_is_active(false)
	is_invincible = true
	invincibility_duration.start()

func apply_power_up(type: PowerUp.TYPE):
	match type:
		PowerUp.TYPE.TRIPLER_SHOOT: weapon_mode = Weapon_Mode.TRIPLE
		PowerUp.TYPE.SHIELD:
			has_shield = true 
			health_component.set_shield(true)
		PowerUp.TYPE.HEALTH:health_component.heal(1)

func _on_fire_cooldown_timeout() -> void:
	can_shoot = true

func _on_invincibility_duration_timeout() -> void:
	is_invincible = false
	hurtbox_component.set_is_active(true)
