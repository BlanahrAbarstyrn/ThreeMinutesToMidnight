class_name EnemyBasePathFollow
extends PathFollow2D

@export var _speed: float = 100.0

func _physics_process(delta: float) -> void:
	progress += _speed * delta
	if progress_ratio > 0.99:
		queue_free()
