extends Node

signal spawn_reusable(position: Vector2, scene: PackedScene)
func emit_spawn_reusable(position: Vector2, scene: PackedScene) -> void:
	spawn_reusable.emit(position, scene)

signal on_firework_pickup(boost: String)
func emit_firework_pickup(boost: String) -> void:
	on_firework_pickup.emit(boost)
