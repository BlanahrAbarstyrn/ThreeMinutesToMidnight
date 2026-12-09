class_name ObjectMovementTargeted
extends ObjectMovement

@export var target_group: String = "player"
@onready var sprite_2d: Sprite2D = $"../Sprite2D"

var _target: Node2D

func _ready() -> void:
	_target = get_tree().get_first_node_in_group(target_group)
	super()

func setup_velocity():
	
	assert(_target, "TargetMover has no target!")
	if _target:
		_velocity = speed * _parent.global_position.direction_to(
			_target.global_position
		)
