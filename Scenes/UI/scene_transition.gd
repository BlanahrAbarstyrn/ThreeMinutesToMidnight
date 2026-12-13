## SceneTransition
extends CanvasLayer

@export var river: PackedScene
@export var fw_display: PackedScene
@export var boss: PackedScene

@onready var animation_player: AnimationPlayer = $AnimationPlayer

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
