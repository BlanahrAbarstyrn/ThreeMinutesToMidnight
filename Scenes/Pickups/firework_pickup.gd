class_name FireworkPickup
extends Reusables

@export var boost: String = "base_scene" ## don't forget to set for each rocket color

@onready var life_timer: Timer = $LifeTimer

func set_enabled() -> void:
	super()
	life_timer.start()
	

func _on_life_timer_timeout() -> void:
	set_disabled()

func _on_detect_picked_up_area_entered(_area: Area2D) -> void:
	SignalHub.emit_firework_pickup(boost, 1)
	set_disabled()
