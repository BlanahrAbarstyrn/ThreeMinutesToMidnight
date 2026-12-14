class_name ObjectMovementHoming
extends ObjectMovement

# don't forget to set Speed and Rotation in Inspector
# leave Direction set to x 0.0, y 0.0

@export var target_group: String = "player"
@onready var sprite_2d: Sprite2D = $"../Sprite2D"

var _target: Node2D

func _ready() -> void:
	_target = get_tree().get_first_node_in_group(target_group)
	super()

func _physics_process(delta: float) -> void:
	if not is_instance_valid(_target):
		sprite_2d.hide()
		return
	var angle_to_target: float = _parent.transform.x.angle_to(
		_parent.global_position.direction_to(_target.global_position)
	)
	var step: float = min(
		abs(angle_to_target),
		deg_to_rad(rotation_speed_degrees) * delta
	)
	_parent.rotate(step * sign(angle_to_target))
	_parent.position += _parent.transform.x * speed * delta
