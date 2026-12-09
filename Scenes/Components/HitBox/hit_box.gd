@tool
class_name HitBox
extends Area2D

# when instantiating HitBox from other nodes, the collision shape
# is not available to update
# use @onready and @export to make it available (option 1) or
# make its children editable (option 2 but carries risk)

signal died(collided_with: Area2D)
signal hit(damage: int)

@export var collision_shape: Shape2D:
	set(value):
		collision_shape = value
		if is_node_ready():
			apply_shape()
@export var max_collisions: int = 1
@export var damage_dealt: int = 15
@export var invincible_duration: float = 0.05
@export var rocket_color: String = "set color"

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var invincible_timer: Timer = $InvincibleTimer

var _collisions_left: int = 0
var _invincible: bool = false

func apply_shape() -> void:
	collision_shape_2d.shape = collision_shape

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_shape()
	reset()

func reset() -> void:
	#print(get_parent().name, " hitbox reset")
	_collisions_left = max_collisions
	invincible_timer.start(invincible_duration)
	_invincible = true

func _on_area_entered(area: Area2D) -> void:
	if _invincible: return
	if area is HitBox:
		hit.emit(area.damage_dealt)
	_collisions_left -= 1
	if _collisions_left <= 0:
		#print(get_parent().name, " hitbox died")
		died.emit(area)


func _on_invincible_timer_timeout() -> void:
	_invincible = false
