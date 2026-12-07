class_name FireworksProgressBar
extends TextureProgressBar

signal empty
signal full

var start_progress: int = 0
var max_progress: int = 100

var _empty: bool = true
var _overfull: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = max_progress
	value = start_progress

func increase_value(val: int) -> void:
	value += val
	if value <= 0 and !_empty:
		_empty = true
		empty.emit()
		value = start_progress
	if value >= 100 and !_overfull:
		_overfull = true
		full.emit()
		value = max_progress
	check_value(value)

func take_damage(damage: int) -> void:
	increase_value(-damage)

func check_value(val) -> void:
	if val > 0 and val < 100:
		_empty = false
		_overfull = false
