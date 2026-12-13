## FloatDownStreamMovement
extends ObjectMovement

var _base_rotation_speed: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_base_rotation_speed = rotation_speed_degrees
	super()

func setup_velocity() -> void:
	_velocity = speed * direction
	_parent.rotation_degrees = randf_range(0, 360)
	rotation_speed_degrees = _base_rotation_speed * randf_range(0.7, 1.3)
	rotation_speed_degrees *= sign(randf_range(-1,1))
