class_name TestReusable
extends Reusables

static var count: int = 1

@onready var label: Label = $Label
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(count)
	count += 1

func set_enabled() -> void:
	super() ## need logic from base class too
	timer.start()

func _on_timer_timeout() -> void:
	set_disabled()
