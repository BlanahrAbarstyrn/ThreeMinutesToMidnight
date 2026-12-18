class_name EnemySpawnWaveManager
extends Node

@export var enabled: bool = true
@export var phase_one_paths_list: Array[Path2D] = []
@export var phase_one_wave_list: Array[EnemySpawnWaveResource] = []
@export var phase_two_paths_list: Array[Path2D] = []
@export var phase_two_wave_list: Array[EnemySpawnWaveResource] = []
@export var phase_three_paths_list: Array[Path2D] = []
@export var phase_three_wave_list: Array[EnemySpawnWaveResource] = []
@export var phase_boss_paths_list: Array[Path2D] = []
@export var phase_boss_wave_list: Array[EnemySpawnWaveResource] = []

@onready var wave_timer: Timer = $WaveTimer
@onready var enemy_ship_timer: Timer = $EnemyShipTimer
@onready var phase_timer: Timer = $PhaseTimer
@onready var spawn_node: Node = $SpawnNode
@onready var phase_cool_down_timer: Timer = $PhaseCoolDownTimer
@onready var notification_timer: Timer = $NotificationTimer
@onready var phase_notification: Control = $PhaseNotification

var _current_phase: int = 0
var _current_wave_index: int = -1
var _current_wave: EnemySpawnWaveResource
var _enemies_spawned: int = 0
var _current_path: Path2D
var _awaiting_next_phase: bool = false

# LOOP:
# start_next_phase() - phase timer starts
# start_next_wave() - wave runs and enemy ship timer starts
### recursion used witin enemy ship timer timeout signal until qty of enemies expected matches, then wave timer started
# as long as awaiting next phase flag is false, start next wave and repeat above steps
# when phase timer times out, awaiting next phase flag flips to true to stop new waves starting
# floating pickups spawning disables
# phase cool down timer started to allow on screen action to wrap up
# when phase cool down timer times out, waves and spawning reactivated and repeat back to start_next_phase()
# cycle repeats until phase count reaches 4
#
# GameData global set up to track phase number
# on phase 4, transition to new boss scene, and phase count changed to 5
# When manager reinitiates in new scene, phase 5 kicks in immediately


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_current_phase = GameData.phase
	phase_timer.wait_time = GameData.phase_timer_wait_time
	if !enabled: return
	start_next_phase()

func _process(_delta: float) -> void:
	if GameData.boss_count >= 14:
		SignalHub.emit_boss_broken()

func phase_tracker() -> void:
	_current_phase += 1
	GameData.phase = _current_phase

func start_next_phase() -> void:
	phase_tracker()
	display_notification(_current_phase)
	phase_timer.start()
	start_next_wave()

func start_next_wave() -> void:
	
	match _current_phase:
		1:
			print("Phase 1: ", _current_phase)
			_current_wave_index = (_current_wave_index + 1) % phase_one_wave_list.size() # modulo by size wraps the array in a loop
			_current_wave = phase_one_wave_list[_current_wave_index]
			_current_path = phase_one_paths_list.pick_random()
			_enemies_spawned = 0
			enemy_ship_timer.start(_current_wave.spawn_interval)
		2:
			print("Phase 2: ", _current_phase)
			_current_wave_index = (_current_wave_index + 1) % phase_two_wave_list.size()
			_current_wave = phase_two_wave_list[_current_wave_index]
			_current_path = phase_two_paths_list.pick_random()
			_enemies_spawned = 0
			enemy_ship_timer.start(_current_wave.spawn_interval)
		3:
			print("Phase 3: ", _current_phase)
			_current_wave_index = (_current_wave_index + 1) % phase_two_wave_list.size()
			_current_wave = phase_two_wave_list[_current_wave_index]
			_current_path = phase_two_paths_list.pick_random()
			_enemies_spawned = 0
			enemy_ship_timer.start(_current_wave.spawn_interval)
		4:
			print("Phase 4: ", _current_phase)
			spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
			clean_up_phase()
			GameData.phase_timer_wait_time = 100.0
			SceneTransition.load_boss_screen()
		5:
			print("Phase 5: ", _current_phase)
			spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
			_current_wave_index = (_current_wave_index + 1) % phase_boss_wave_list.size()
			_current_wave = phase_boss_wave_list[_current_wave_index]
			_current_path = phase_boss_paths_list.pick_random()
			_enemies_spawned = 0
			enemy_ship_timer.start(_current_wave.spawn_interval)
		6:
			print("Phase 6: ", _current_phase)
			SceneTransition.stop_river_battle_music()
			spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
			clean_up_phase()
			GameData.phase_timer_wait_time = 22.0
			SceneTransition.load_final_score_screen()
		7:
			print("Phase 7: ", _current_phase)
			spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
			SceneTransition.play_auld_lang_syne()
		8:
			print("Phase _: ", _current_phase)
			GameData.phase_timer_wait_time = 90.0
			SceneTransition.stop_auld_lang_syne()
			spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
			SceneTransition.load_display_screen()

func display_notification(phase: int) -> void:
	notification_timer.start()
	match phase:
		1:
			phase_notification.notification_sound.play()
			phase_notification.notification_sound.play()
			phase_notification.color_rect.show()
			phase_notification.phase_one_label.show()
		2:
			phase_notification.notification_sound.play()
			phase_notification.notification_sound.play()
			phase_notification.color_rect.show()
			phase_notification.phase_two_label.show()
		3:
			phase_notification.notification_sound.play()
			phase_notification.notification_sound.play()
			phase_notification.color_rect.show()
			phase_notification.phase_three_label.show()
		4:
			phase_notification.color_rect.show()
			phase_notification.end_phase_three_label.show()
		5:
			phase_notification.notification_sound.play()
			phase_notification.notification_sound.play()
			phase_notification.color_rect.show()
			phase_notification.boss_phase_label.show()
		6:
			phase_notification.color_rect.show()
			phase_notification.end_boss_phase_label.show()
		7:
			SignalHub.emit_boss_defeated()
			phase_notification.color_rect.show()
			phase_notification.final_score_label.show()
			if GameData.boss_count >= 14:
				phase_notification.with_bonus_label.show()
		8:
			phase_notification.color_rect.show()
			phase_notification.show_phase_label.show()
		_:
			return


func clean_up_phase() -> void:
	for node in get_tree().get_nodes_in_group("phase_cleanup"):
		var notifier = node.get_node_or_null("VisibleOnScreenNotifier2D")
		if notifier and notifier.is_on_screen():
			var tween = node.create_tween()
			tween.tween_property(node, "modulate:a", 0.0, 0.4)
			tween.finished.connect(node.queue_free)


func _on_wave_timer_timeout() -> void:
	if _awaiting_next_phase == false:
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

func _on_phase_timer_timeout() -> void:
	_awaiting_next_phase = true
	spawn_node.process_mode = Node.PROCESS_MODE_DISABLED
	phase_cool_down_timer.start()


func _on_phase_cool_down_timer_timeout() -> void:
	_awaiting_next_phase = false
	spawn_node.process_mode = Node.PROCESS_MODE_INHERIT
	start_next_phase()


func _on_notification_timer_timeout() -> void:
	phase_notification.reset()
