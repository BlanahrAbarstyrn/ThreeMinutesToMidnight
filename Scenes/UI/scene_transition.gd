## SceneTransition
extends CanvasLayer

@export var river: PackedScene
@export var fw_display: PackedScene
@export var boss: PackedScene
@export var final_score: PackedScene
@export var title_screen: PackedScene
@export var controls_screen: PackedScene
@export var how_to_play_screen: PackedScene
@export var settings: PackedScene
@export var credits: PackedScene

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var background_sound: AudioStreamPlayer = $BackgroundSound
@onready var auld_lang_syne: AudioStreamPlayer = $AuldLangSyne

var _next_scene: PackedScene


func change_to_next() -> void:
	get_tree().change_scene_to_packed(_next_scene)


func start_transition(next_scene: PackedScene) -> void:
	_next_scene = next_scene
	animation_player.play("fade")


func ui_to_ui_transition(next_scene: PackedScene) -> void:
	_next_scene = next_scene
	animation_player.play("ui_to_ui")

func load_river_screen() -> void:
	play_river_battle_music()
	start_transition(river)


func load_display_screen() -> void:
	start_transition(fw_display)


func load_boss_screen() -> void:
	play_river_battle_music()
	start_transition(boss)


func load_final_score_screen() -> void:
	start_transition(final_score)


func play_river_battle_music() -> void:
	if !background_music.playing:
		background_music.play()
	if !background_sound.playing:
		background_sound.play()


func stop_river_battle_music() -> void:
	background_music.stop()
	background_sound.stop()


func play_auld_lang_syne() -> void:
	auld_lang_syne.play()


func stop_auld_lang_syne() -> void:
	auld_lang_syne.stop()


func load_title_screen() -> void:
	if !background_sound.playing:
		background_sound.play()
	ui_to_ui_transition(title_screen)


func load_controls_screen() -> void:
	if !background_sound.playing:
		background_sound.play()
	ui_to_ui_transition(controls_screen)


func load_how_to_play_screen() -> void:
	if !background_sound.playing:
		background_sound.play()
	ui_to_ui_transition(how_to_play_screen)


func load_settings_screen() -> void:
	if !background_sound.playing:
		background_sound.play()
	ui_to_ui_transition(settings)


func load_credits_screen() -> void:
	if !background_sound.playing:
		background_sound.play()
	ui_to_ui_transition(credits)


func fade_audio_transition() -> void:
	var bus = AudioServer.get_bus_index("Master")
	var tween = create_tween()
	
	tween.tween_method(
		func(db: float) -> void: AudioServer.set_bus_volume_db(bus, db),
		AudioServer.get_bus_volume_db(bus), -80.0, 1.5
	)
	tween.tween_method(
		func(db: float) -> void: AudioServer.set_bus_volume_db(bus, db),
		-80.0, 0.0, 1.5
	)
