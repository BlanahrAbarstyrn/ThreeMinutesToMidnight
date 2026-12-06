extends Node

signal spawn_reusable(position: Vector2, scene: PackedScene)

func emit_spawn_reusable(position: Vector2, scene: PackedScene) -> void:
	spawn_reusable.emit(position, scene)
