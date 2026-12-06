class_name ObjectMovement
extends Node

@export var speed: float = 0.0
@export var rotation_speed_degrees: float = 0.0
@export var direction: Vector2 = Vector2.ZERO

var _parent: Node2D
var _velocity: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_parent = get_parent() as Node2D
	assert(_parent, "Movement must be child of Node2D")
	setup_velocity()

func setup_velocity() -> void:
	_velocity = speed * direction.normalized()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	_parent.position += _velocity * delta
	_parent.rotation_degrees += rotation_speed_degrees * delta
