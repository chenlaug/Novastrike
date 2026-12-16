extends Node
class_name WaveSpawner

@onready var spawn_timer: Timer = $SpawnTimer
@onready var wave_timer: Timer = $WaveTimer

@export var spawn_interval: float
@export var time_between_waves: float
@export var enemy_scenes: Array[PackedScene]

var currentWave: int = 0
var enemies_to_spawn: int 
var enemies_alive: int
var min_spawn_interval: float = 0.5

signal wave_started(nbrWave: int)
signal enemy_killed(nbrKills: int)

func start_wave():
	currentWave += 1
	wave_started.emit(currentWave)
	enemies_to_spawn = 3 + (2 * currentWave)
	spawn_timer.start(spawn_interval)
	print("NBR wave", currentWave)

func _spawn_enemy():
	var view: Rect2 = get_viewport().get_canvas_transform().affine_inverse() * get_viewport().get_visible_rect()
	var top: float = view.position.y
	var right: float = view.end.x
	var left: float = view.position.x
	var positionToTopSpawn: float = top - 20
	var positionTopWitdhSpawn: float = randf_range(left + 30, right - 30)
	var e: Enemy = _pick_enemy_scene().instantiate()
	e.killed.connect(_on_enemy_killed)
	e.escaped.connect(_on_enemy_escaped)
	get_parent().add_child(e)
	e.global_position = Vector2(positionTopWitdhSpawn,positionToTopSpawn)
	enemies_alive += 1
	
func _pick_enemy_scene() -> PackedScene:
	var unlocked: int = min(currentWave, enemy_scenes.size())
	return enemy_scenes.slice(0, unlocked).pick_random()

func _on_enemy_killed(score: int):
	enemies_alive -= 1
	enemy_killed.emit(score)
	_check_wave_end()
	
func _on_enemy_escaped():
	enemies_alive -= 1
	_check_wave_end()

func _end_wave():
	spawn_interval = max(min_spawn_interval, spawn_interval * 0.9)
	wave_timer.start(time_between_waves)

func _check_wave_end():
	if enemies_to_spawn <= 0 and enemies_alive <= 0:
		_end_wave()

func _on_spawn_timer_timeout() -> void:
	enemies_to_spawn -= 1
	_spawn_enemy()
	if enemies_to_spawn <= 0:
		spawn_timer.stop()

func _on_wave_timer_timeout() -> void:
	print("pause terminée")
	start_wave()
