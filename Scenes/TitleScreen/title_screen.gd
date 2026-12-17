extends Control

@onready var play_button: Button = $CanvasLayer/MarginContainer/VBoxContainer/PlayButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_button.grab_focus.call_deferred()
