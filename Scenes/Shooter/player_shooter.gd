## PlayerShooter
extends Node2D

@export var projectile_scene: PackedScene
@export var input_shoot: String = "shoot"
@export var launch_effect: AudioStream

@onready var launch_sound: AudioStreamPlayer2D = $LaunchSound
@onready var cool_down_timer: Timer = $CoolDownTimer

var can_shoot: bool = true

func _ready() -> void:
	launch_sound.stream = launch_effect

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(input_shoot) && can_shoot == true:
		SignalHub.emit_spawn_reusable(global_position, projectile_scene)
		launch_sound.play()
		can_shoot = false
		cool_down_timer.start()

func _on_cool_down_timer_timeout() -> void:
	can_shoot = true
