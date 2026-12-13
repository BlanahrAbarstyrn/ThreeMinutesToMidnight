## EnemyBossBoatPathFollow
extends EnemyBasePathFollow

func _ready() -> void:
	super()
	sprite_2d.hide()

func _on_health_bar_died() -> void:
	SignalHub.emit_boss_boat_gun_died()
	shooter.set_can_shoot(false)
	_set_collision(false)
	SignalHub.emit_spawn_reusable(
		global_position, explosion_scene
	)
	sprite_2d.show()
	sprite_2d.self_modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(sprite_2d, "self_modulate:a", 1.0, 1.0)
