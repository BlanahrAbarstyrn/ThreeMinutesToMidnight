extends Control

@onready var main_menu_button: Button = $CanvasLayer/MarginContainer/VBoxContainer/HBoxContainer2/MainMenuButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu_button.grab_focus.call_deferred()
