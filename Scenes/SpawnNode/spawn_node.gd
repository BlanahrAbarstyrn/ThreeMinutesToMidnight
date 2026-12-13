## SpawnNode
extends Node

@export var scenes: Array[PackedScene] = []
@export var chance_spawn: Array[int] = [90, 70, 50, 30, 20, 40]
@export var enabled: bool = true
@export var wait_time: float = 5.0

@onready var spawn_timer: Timer = $SpawnTimer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !enabled: return
	spawn_timer.start(wait_time)


func _on_spawn_timer_timeout() -> void:
	if !scenes: return
	
	var rng = RandomNumberGenerator.new()
	var rand_x: float = randf_range(100.0,1100.0)
	SignalHub.emit_spawn_reusable(
		Vector2(rand_x, -200), 
		scenes[rng.rand_weighted(chance_spawn)]
		)
