extends PathFollow2D

@export var speed: float = 25.0

func _physics_process(delta: float) -> void:
	progress += speed * delta
