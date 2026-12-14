## SignalHub
extends Node

signal spawn_reusable(position: Vector2, scene: PackedScene)
func emit_spawn_reusable(position: Vector2, scene: PackedScene) -> void:
	spawn_reusable.emit(position, scene)

signal on_firework_pickup(boost: String, plus_or_minus: int)
func emit_firework_pickup(boost: String, plus_or_minus: int) -> void:
	on_firework_pickup.emit(boost, plus_or_minus)

signal on_player_take_loss(loss: int)
func emit_player_take_loss(loss: int) -> void:
	on_player_take_loss.emit(loss)

signal on_boss_boat_gun_died()
func emit_boss_boat_gun_died() -> void:
	on_boss_boat_gun_died.emit()

signal boss_defeated()
func emit_boss_defeated() -> void:
	boss_defeated.emit()

signal on_boss_broken()
func emit_boss_broken() -> void:
	on_boss_broken.emit()
