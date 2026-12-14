## SceneTransition
extends CanvasLayer

@export var river: PackedScene
@export var fw_display: PackedScene
@export var boss: PackedScene
@export var final_score: PackedScene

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


func load_river_screen() -> void:
	start_transition(river)


func load_display_screen() -> void:
	start_transition(fw_display)


func load_boss_screen() -> void:
	start_transition(boss)


func load_final_score_screen() -> void:
	start_transition(final_score)


func stop_river_battle_music() -> void:
	background_music.stop()
	background_sound.stop()

func play_auld_lang_syne() -> void:
	auld_lang_syne.play()


func stop_auld_lang_syne() -> void:
	auld_lang_syne.stop()
