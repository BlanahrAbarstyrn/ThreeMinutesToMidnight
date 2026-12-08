class_name GameHud
extends Control

@export var red_boost: int = 5
@export var blue_boost: int = 10
@export var green_boost: int = 20
@export var yellow_boost: int = 25
@export var powder_boost: int = 25

@onready var raw_score_number: Label = $CanvasLayer/MC/VB/HBFireworks/RawScoreButton/RawScoreNumber
@onready var boost_sound: AudioStreamPlayer = $BoostSound
@onready var red_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/RedFireworksProgressBar
@onready var blue_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/BlueFireworksProgressBar
@onready var green_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/GreenFireworksProgressBar
@onready var yellow_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/YellowFireworksProgressBar
@onready var powder_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/PowderFireworksProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_firework_pickup.connect(on_firework_pickup)
	SignalHub.on_player_take_loss.connect(on_player_take_loss)


func _process(_delta: float) -> void:
	calc_raw_score_value()


func on_player_take_loss(loss: int) -> void:
	if loss <= red_boost:
		red_fireworks_progress_bar.value = set_progress_bar_value(red_fireworks_progress_bar, red_boost, -1)
	elif loss <= blue_boost:
		blue_fireworks_progress_bar.value = set_progress_bar_value(blue_fireworks_progress_bar, blue_boost, -1)
	elif loss <= green_boost:
		green_fireworks_progress_bar.value = set_progress_bar_value(green_fireworks_progress_bar, green_boost, -1)
	elif loss <= yellow_boost:
		yellow_fireworks_progress_bar.value = set_progress_bar_value(yellow_fireworks_progress_bar, yellow_boost, -1)
	elif loss <= powder_boost:
		powder_fireworks_progress_bar.value = set_progress_bar_value(powder_fireworks_progress_bar, powder_boost, -1)
	else:
		return


func on_firework_pickup(boost: String, plus_or_minus: int) -> void:
	boost_sound.play()
	
	match boost:
		"red":
			red_fireworks_progress_bar.value = set_progress_bar_value(red_fireworks_progress_bar, red_boost, plus_or_minus)
		"blue":
			blue_fireworks_progress_bar.value = set_progress_bar_value(blue_fireworks_progress_bar, blue_boost, plus_or_minus)
		"green":
			green_fireworks_progress_bar.value = set_progress_bar_value(green_fireworks_progress_bar, green_boost, plus_or_minus)
		"yellow":
			yellow_fireworks_progress_bar.value = set_progress_bar_value(yellow_fireworks_progress_bar, yellow_boost, plus_or_minus)
		"powder":
			powder_fireworks_progress_bar.value = set_progress_bar_value(powder_fireworks_progress_bar, powder_boost, plus_or_minus)
		_:
			return


func set_progress_bar_value(progress_bar: FireworksProgressBar, boost_value: int, plus_or_minus: int):
	var value_to_update = progress_bar.value
	value_to_update += boost_value * plus_or_minus
	if value_to_update <= 0:
		return 0
	elif value_to_update >= 100:
		return 100
	else:
		return value_to_update


func calc_raw_score_value() -> void:
	var raw_score: int = int(
		red_fireworks_progress_bar.value +
		blue_fireworks_progress_bar.value +
		green_fireworks_progress_bar.value +
		yellow_fireworks_progress_bar.value +
		powder_fireworks_progress_bar.value
	)
	raw_score_number.text = "%04d" % raw_score
