## GameData
extends Node

# trackers for GameHud
var red_progress_bar: float = 0.0
var blue_progress_bar: float = 0.0
var green_progress_bar: float = 0.0
var yellow_progress_bar: float = 0.0
var powder_progress_bar: float = 0.0
var raw_score: int = 0
var balance_score: int = 0

# tracker for EnemySpawnWaveManager
var phase: int = 0
var boss_count: int = 0

# setings for timers
var phase_timer_wait_time: float = 20.0

# setting for game controller rumbles
var controller_rumbles_allowed: bool = true
