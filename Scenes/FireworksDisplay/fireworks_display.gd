class_name FireworksDisplay
extends Node2D

@export var fireworks_particles: Array[CPUParticles2D] = []
@export var chance_spawn: Array[int] = [60, 50, 40, 30]
@export var wait_time: float = 1.0
@export var show_time: float = 32.0
@export var enabled: bool = true

@onready var show_timer: Timer = $ShowTimer
@onready var launch_timer: Timer = $LaunchTimer
@onready var fireworks_sound: AudioStreamPlayer = $FireworksSound
@onready var crowd_response_sound: AudioStreamPlayer = $CrowdResponseSound
@onready var thanks_label: Label = $CanvasLayer/MarginContainer/ThanksLabel
@onready var main_menu_button: Button = $CanvasLayer/MarginContainer/MainMenuButton

var crowd_sounds: Array[AudioStream] = [
	preload("uid://drt03ckeq1lyp"), # best, index 0 -
	preload("uid://bb7x84stru2lf"), # mid, index 1 -
	preload("uid://cceuifobfhpc3"), # low, index 2 -
	preload("uid://n4xgqp67n62l"), # poor, index 3 -
	preload("uid://bpgav8k4dk1k8") # crickets, index 4
]

var crowd_index: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !enabled: return
	thanks_label.hide()
	main_menu_button.hide()
	set_variables_based_on_balance_score()
	show_setup()



func show_setup() -> void:
	launch_timer.start(randf_range(0.5,1.0))
	show_timer.start(show_time)
	fireworks_sound.play()


func set_variables_based_on_balance_score() -> void:
	print("score coming into variable setup", GameData.balance_score)
	if GameData.balance_score >= 75.0:
		show_time = 32.0
		enabled = true
		crowd_index = 0
		return
	elif GameData.balance_score >= 50.0:
		show_time = 16.0
		enabled = true
		crowd_index = 1
		return
	elif GameData.balance_score >= 25.0:
		show_time = 8.0
		enabled = true
		crowd_index = 2
		return
	if GameData.balance_score > 0:
		show_time = 4.0
		enabled = true
		crowd_index = 3
		return
	else:
		show_time = 0.05
		enabled = false
		crowd_index = 4


func play_crowd_response(index: int) -> void:
	if index >= 0 and index < crowd_sounds.size():
		crowd_response_sound.stream = crowd_sounds[index]
		crowd_response_sound.play()


func _on_show_timer_timeout() -> void:
	enabled = false
	fireworks_sound.stop()
	launch_timer.stop()
	thanks_label.show()
	play_crowd_response(crowd_index)
	main_menu_button.show()
	main_menu_button.modulate.a = 0.0
	var tween = main_menu_button.create_tween()
	tween.tween_property(main_menu_button, "modulate:a", 1.0, 10.0)


func _on_launch_timer_timeout() -> void:
	if !fireworks_particles: return
	
	var rng = RandomNumberGenerator.new()
	var rand_x: float = randf_range(400.0,800.0)
	var rand_y: float = randf_range(300.0,600.0)
	var chosen_firework: CPUParticles2D = fireworks_particles[rng.rand_weighted(chance_spawn)]
	chosen_firework.position = Vector2(rand_x, rand_y)
	chosen_firework.restart()
	launch_timer.start(randf_range(0.5,1.0))
