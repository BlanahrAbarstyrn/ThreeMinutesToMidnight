extends AudioStreamPlayer2D


@export var target_group: String = "player"


var _target: Node2D

func _ready() -> void:
	_target = get_tree().get_first_node_in_group(target_group)


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(_target):
		stop()
		return
