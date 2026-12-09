class_name EnemySpawnWaveManager
extends Node

@export var enabled: bool = true
@export var path_list: Array[Path2D] = []
@export var wave_list: Array[EnemySpawnWaveResource] = []

@onready var wave_timer: Timer = $WaveTimer
@onready var enemy_ship_timer: Timer = $EnemyShipTimer

var _current_wave_index: int = -1
var _current_wave: EnemySpawnWaveResource
var _enemies_spawned: int = 0
var _current_path: Path2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !enabled: return
	start_next_wave()

func start_next_wave() -> void:
	_current_wave_index = (_current_wave_index + 1) % wave_list.size() # modulo by size wraps the array in a loop
	_current_wave = wave_list[_current_wave_index]
	_current_path = path_list.pick_random()
	_enemies_spawned = 0
	enemy_ship_timer.start(_current_wave.spawn_interval)

func _on_wave_timer_timeout() -> void:
	start_next_wave()

func _on_enemy_ship_timer_timeout() -> void:
	var enemy: EnemyBasePathFollow = _current_wave.enemy_scene.instantiate()
	_current_path.add_child(enemy)
	_enemies_spawned += 1
	if _enemies_spawned == _current_wave.enemy_count:
		enemy_ship_timer.stop() # redundant and could be removed
		wave_timer.start(_current_wave.wave_interval)
	else:
		enemy_ship_timer.start()
