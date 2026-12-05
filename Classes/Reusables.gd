class_name Reusables
extends Node2D

var its_available: bool:
	get: return !visible

func _enter_tree() -> void:
	set_disabled()

func set_enabled() -> void:
	set_deferred("process_mode", Node.PROCESS_MODE_INHERIT)
	show()

func set_disabled() -> void:
	set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	hide()
