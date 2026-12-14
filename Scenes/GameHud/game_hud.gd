class_name GameHud
extends Control

@export var red_boost: int = 5
@export var blue_boost: int = 10
@export var green_boost: int = 20
@export var yellow_boost: int = 25
@export var powder_boost: int = 25

@onready var balance_bonus_score_number: Label = $CanvasLayer/MC/VB/HBFireworks/BalanceBonusScoreButton/BalanceBonusScoreNumber
@onready var raw_score_number: Label = $CanvasLayer/MC/VB/HBFireworks/RawScoreButton/RawScoreNumber
@onready var boost_sound: AudioStreamPlayer = $BoostSound
@onready var red_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/RedFireworksProgressBar
@onready var blue_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/BlueFireworksProgressBar
@onready var green_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/GreenFireworksProgressBar
@onready var yellow_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/YellowFireworksProgressBar
@onready var powder_fireworks_progress_bar: FireworksProgressBar = $CanvasLayer/MC/VB/HBFireworks/PowderFireworksProgressBar
@onready var canvas_layer: CanvasLayer = $CanvasLayer

var show_score: int = 0
var raw_score: int = 0
var boss_boat_gun_died_count: int = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_hud_data()
	SignalHub.on_firework_pickup.connect(on_firework_pickup)
	SignalHub.on_player_take_loss.connect(on_player_take_loss)
	SignalHub.on_boss_boat_gun_died.connect(on_boss_boat_gun_died)
	SignalHub.boss_defeated.connect(add_boss_bonus)


func _process(_delta: float) -> void:
	calc_raw_score_value()
	calc_balance_score_value()


func update_hud_data() -> void:
	red_fireworks_progress_bar.value = GameData.red_progress_bar
	blue_fireworks_progress_bar.value = GameData.blue_progress_bar
	green_fireworks_progress_bar.value = GameData.green_progress_bar
	yellow_fireworks_progress_bar.value = GameData.yellow_progress_bar
	powder_fireworks_progress_bar.value = GameData.powder_progress_bar
	raw_score = GameData.raw_score
	raw_score_number.text = "%05d" % raw_score
	show_score = GameData.balance_score
	balance_bonus_score_number.text = "%03d" % show_score


func on_player_take_loss(loss: int) -> void:
	if loss <= red_boost:
		red_fireworks_progress_bar.value = set_progress_bar_value(red_fireworks_progress_bar, red_boost, -1)
		GameData.red_progress_bar = red_fireworks_progress_bar.value
	elif loss <= blue_boost:
		blue_fireworks_progress_bar.value = set_progress_bar_value(blue_fireworks_progress_bar, blue_boost, -1)
		GameData.blue_progress_bar = blue_fireworks_progress_bar.value
	elif loss <= green_boost:
		green_fireworks_progress_bar.value = set_progress_bar_value(green_fireworks_progress_bar, green_boost, -1)
		GameData.green_progress_bar = green_fireworks_progress_bar.value
	elif loss <= yellow_boost:
		yellow_fireworks_progress_bar.value = set_progress_bar_value(yellow_fireworks_progress_bar, yellow_boost, -1)
		GameData.yellow_progress_bar = yellow_fireworks_progress_bar.value
	elif loss <= powder_boost:
		powder_fireworks_progress_bar.value = set_progress_bar_value(powder_fireworks_progress_bar, powder_boost, -1)
		GameData.powder_progress_bar = powder_fireworks_progress_bar.value
	else:
		return


func on_firework_pickup(boost: String, plus_or_minus: int) -> void:
	if plus_or_minus > 0:
		boost_sound.play()
	
	match boost:
		"red":
			red_fireworks_progress_bar.value = set_progress_bar_value(red_fireworks_progress_bar, red_boost, plus_or_minus)
			GameData.red_progress_bar = red_fireworks_progress_bar.value
		"blue":
			blue_fireworks_progress_bar.value = set_progress_bar_value(blue_fireworks_progress_bar, blue_boost, plus_or_minus)
			GameData.blue_progress_bar = blue_fireworks_progress_bar.value
		"green":
			green_fireworks_progress_bar.value = set_progress_bar_value(green_fireworks_progress_bar, green_boost, plus_or_minus)
			GameData.green_progress_bar = green_fireworks_progress_bar.value
		"yellow":
			yellow_fireworks_progress_bar.value = set_progress_bar_value(yellow_fireworks_progress_bar, yellow_boost, plus_or_minus)
			GameData.yellow_progress_bar = yellow_fireworks_progress_bar.value
		"powder":
			powder_fireworks_progress_bar.value = set_progress_bar_value(powder_fireworks_progress_bar, powder_boost, plus_or_minus)
			GameData.powder_progress_bar = powder_fireworks_progress_bar.value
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
	raw_score = int(
		red_fireworks_progress_bar.value +
		blue_fireworks_progress_bar.value +
		green_fireworks_progress_bar.value +
		yellow_fireworks_progress_bar.value +
		powder_fireworks_progress_bar.value +
		(show_score * 100)
	)
	GameData.raw_score = raw_score
	raw_score_number.text = "%05d" % raw_score


func calc_balance_score_value() -> void:
	# progress bars: [red, blue, green, yellow, powder]
	# Returns a 0 to 100 show score
	# normalization step not needed since progress bars already
	# converted to a 0 to 100 scale to display fullness
	
	var progress_bars: Array = [red_fireworks_progress_bar.value, blue_fireworks_progress_bar.value, green_fireworks_progress_bar.value, yellow_fireworks_progress_bar.value, powder_fireworks_progress_bar.value]
	var fireworks_mean: float = (progress_bars[0] + progress_bars[1] + progress_bars[2] + progress_bars[3]) / 4.0
	var powder: float = powder_fireworks_progress_bar.value
	
	# No powder, no show
	if powder <= 0.0:
		show_score = int(0.0)
	
	# Tier 1: balance across the four fireworks colors (100 = identical)
	
	# For each of the four colors, the code takes how far the gauge sits from the mean,
	# squares that difference so above and below average values both count as positive,
	# and adds the results together.
	
	# Dividing the sum of squares by 4 gives the average squared deviation (the variance),
	# and sqrt turns that back into the spread (the standard deviation) on the same 0 to 100 scale.
	
	var sum_of_squares: float = 0.0
	for i in range(4):
		sum_of_squares += pow(float(progress_bars[i]) - fireworks_mean, 2)
		# pow(base, exponent) ... pow(x, 2) means (x * x) or (x squared)
	
	const MAX_SPREAD: float = 100.0 # 50.0 felt punishing for slight imbalances - tune this number until it feels right
	var spread: float = sqrt(sum_of_squares / 4.0)
	var balance: float = maxf(100.0 - (spread / MAX_SPREAD) * 100.0, 0.0)
	
	# Tier 2: launchable fill, limited by whichever is lower
	var launchable: float = minf(fireworks_mean, powder)
	show_score = roundi(balance * launchable / 100.0)
	GameData.balance_score = show_score
	balance_bonus_score_number.text = "%03d" % show_score


func add_boss_bonus() -> void:
	if GameData.boss_count >= 14:
		red_fireworks_progress_bar.value = set_progress_bar_value(red_fireworks_progress_bar, 25, 1)
		GameData.red_progress_bar = red_fireworks_progress_bar.value
		blue_fireworks_progress_bar.value = set_progress_bar_value(blue_fireworks_progress_bar, 25, 1)
		GameData.blue_progress_bar = blue_fireworks_progress_bar.value
		green_fireworks_progress_bar.value = set_progress_bar_value(green_fireworks_progress_bar, 25, 1)
		GameData.green_progress_bar = green_fireworks_progress_bar.value
		yellow_fireworks_progress_bar.value = set_progress_bar_value(yellow_fireworks_progress_bar, 25, 1)
		GameData.yellow_progress_bar = yellow_fireworks_progress_bar.value
		powder_fireworks_progress_bar.value = set_progress_bar_value(powder_fireworks_progress_bar, 75, 1)
		GameData.powder_progress_bar = powder_fireworks_progress_bar.value
		calc_raw_score_value()
		calc_balance_score_value()
	print("balance score after addding boss bonus", GameData.balance_score)


func on_boss_boat_gun_died() -> void:
	boss_boat_gun_died_count += 1
	GameData.boss_count = boss_boat_gun_died_count
	print("Boss Gun Count: ", boss_boat_gun_died_count)
