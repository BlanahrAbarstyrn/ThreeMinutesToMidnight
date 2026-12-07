class_name HealthBar
extends TextureProgressBar

signal died

@export var start_health: int = 100
@export var max_health: int = 100

var has_died: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = max_health
	value = start_health

func increase_value(val: int) -> void:
	value += val
	if value <= 0 and !has_died:
		died.emit()
		has_died = true

func take_damage(dmg: int) -> void:
	increase_value(-dmg)
