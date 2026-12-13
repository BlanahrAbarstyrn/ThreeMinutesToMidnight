extends EnemyBasePathFollow

func _ready() -> void:
	super()
	sprite_2d.hide()

func _on_health_bar_died() -> void:
	shooter.set_can_shoot(false)
	_set_collision(false)
	SignalHub.emit_spawn_reusable(
		global_position, explosion_scene
	)
	sprite_2d.show()
