class_name FireworksDisplay
extends Node2D

@export var fireworks_particles: Array[CPUParticles2D] = []
@export var chance_spawn: Array[int] = [60, 50, 40, 30]
@export var wait_time: float = 1.0
@export var show_time: float = 34.0
@export var enabled: bool = true

@onready var show_timer: Timer = $ShowTimer
@onready var launch_timer: Timer = $LaunchTimer
@onready var fireworks_sound: AudioStreamPlayer = $FireworksSound
@onready var crowd_response_sound: AudioStreamPlayer = $CrowdResponseSound
@onready var thanks_label: Label = $CanvasLayer/MarginContainer/ThanksLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !enabled: return
	launch_timer.start(randf_range(0.5,1.0))
	show_timer.start(show_time)
	fireworks_sound.play()


func _on_show_timer_timeout() -> void:
	enabled = false
	fireworks_sound.stop()
	launch_timer.stop()
	thanks_label.show()
	crowd_response_sound.play()


func _on_launch_timer_timeout() -> void:
	if !fireworks_particles: return
	
	var rng = RandomNumberGenerator.new()
	var rand_x: float = randf_range(400.0,800.0)
	var rand_y: float = randf_range(300.0,600.0)
	var chosen_firework: CPUParticles2D = fireworks_particles[rng.rand_weighted(chance_spawn)]
	chosen_firework.position = Vector2(rand_x, rand_y)
	chosen_firework.restart()
	chosen_firework.position = Vector2(rand_x, rand_y)
	chosen_firework.restart()
	chosen_firework.position = Vector2(rand_x, rand_y)
	chosen_firework.restart()
	launch_timer.start(randf_range(0.5,1.0))
