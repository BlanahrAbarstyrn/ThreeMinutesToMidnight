extends Button


func _on_pressed() -> void:
	SceneTransition.load_river_screen()
	reset_for_new_game()
	print("Phase wait time on play: ", GameData.phase_timer_wait_time)


func reset_for_new_game() -> void:
	GameData.red_progress_bar = 0.0
	GameData.blue_progress_bar = 0.0
	GameData.green_progress_bar = 0.0
	GameData.yellow_progress_bar = 0.0
	GameData.powder_progress_bar = 0.0
	GameData.raw_score = 0
	GameData.balance_score = 0
	
	GameData.phase = 0
	GameData.boss_count = 0
	
