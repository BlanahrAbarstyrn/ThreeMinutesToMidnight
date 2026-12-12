extends Node2D

@onready var boss_phase_timer: Timer = $BossPhaseTimer

func _ready() -> void:
	#boss_phase_timer.start()
	pass


func _on_boss_phase_timer_timeout() -> void:
	SceneTransition.load_display_screen()
