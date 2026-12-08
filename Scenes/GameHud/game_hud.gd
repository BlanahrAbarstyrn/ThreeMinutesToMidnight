class_name GameHud
extends Control

@onready var boost_sound: AudioStreamPlayer = $BoostSound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_firework_pickup.connect(on_firework_pickup)

func on_firework_pickup(boost: String) -> void:
	## code to manipulate progress bars goes here
	boost_sound.play()
