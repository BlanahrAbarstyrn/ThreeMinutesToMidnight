class_name Reusables
extends Node2D

var its_available: bool:
	get: return !visible

func _enter_tree() -> void:
	set_disabled()

#func _ready() -> void:
	#add_to_group("phase_cleanup")

func set_enabled() -> void:
	#print("set_enabled")
	set_deferred("process_mode", Node.PROCESS_MODE_INHERIT)
	show()

func set_disabled() -> void:
	#print("set_disabled")
	set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	hide()
