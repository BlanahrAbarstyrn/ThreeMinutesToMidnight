## Shooter
extends Node2D

@export var shoot_wait: float = 3.0
@export var shoot_variance: float = 1.0
@export var shoot_timer: Timer
@export var projectileScene: PackedScene ## this will be the projectile
@export var launch_effect: AudioStream

@onready var launch_sound: AudioStreamPlayer2D = $LaunchSound

var _can_shoot: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_can_shoot(true)
	restart_timer()
	launch_sound.stream = launch_effect

func restart_timer() -> void:
	Utils.set_start_timer(shoot_timer, shoot_wait, shoot_variance)
	launch_sound.play()

func _on_shoot_timer_timeout() -> void:
	if _can_shoot:
		restart_timer()
		SignalHub.emit_spawn_reusable(global_position, projectileScene)
	else:
		return

func set_can_shoot(can_shoot) -> void:
	_can_shoot = can_shoot
