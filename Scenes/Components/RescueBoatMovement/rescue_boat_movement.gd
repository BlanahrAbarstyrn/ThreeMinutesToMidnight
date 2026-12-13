## RescueBoatMovement
extends Node

@export var speed: float = 250
@export var input_up: String = "up"
@export var input_down: String = "down"
@export var input_left: String = "left"
@export var input_right: String = "right"
@export var left_margin: float = 70.0
@export var right_margin: float = 70.0
@export var bottom_margin: float = 70.0
@export var top_margin: float = 70.0

var _parent: Node2D
var _movement_rect: Rect2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_movement_rect()


func _physics_process(delta: float) -> void:
	call_deferred("update_movement_rect")
	var input: Vector2 = Vector2(
		Input.get_axis(input_left, input_right),
		Input.get_axis(input_up, input_down)
	).normalized()
	_parent.position += input * speed * delta
	_parent.position = _parent.position.clamp(
		_movement_rect.position,
		_movement_rect.end
	)

func update_movement_rect() -> void:
	_parent = get_parent() as Node2D
	if !_parent:
		printerr("PlayerMovement not attached to Node2D!")
		queue_free()
	else:
		_movement_rect = _parent.get_viewport_rect().grow_individual(
			-left_margin,
			-top_margin,
			-right_margin,
			-bottom_margin
			)
