extends Control


@onready var background_h_slider: HSlider = $CanvasLayer/MarginContainer/VBoxContainer/HBoxContainer/BackgroundHSlider
@onready var effects_h_slider: HSlider = $CanvasLayer/MarginContainer/VBoxContainer/HBoxContainer2/EffectsHSlider
@onready var main_menu_button: Button = $CanvasLayer/MarginContainer2/HBoxContainer/MainMenuButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu_button.grab_focus.call_deferred()
	slider_setup(background_h_slider, "BGM")
	slider_setup(effects_h_slider, "SFX")
	


func slider_setup(slider: HSlider, bus_name: String) -> void:
	var bus_index = AudioServer.get_bus_index(bus_name)
	
	slider.set_value_no_signal(
		db_to_linear(AudioServer.get_bus_volume_db(bus_index))
	)
	
	slider.value_changed.connect(
		func(value: float) -> void:
			AudioServer.set_bus_volume_db(bus_index, linear_to_db(value))
	)
