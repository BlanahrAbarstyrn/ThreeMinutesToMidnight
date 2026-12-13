## MudSlideExplosion
extends Reusables

@onready var pieces: Node2D = $Pieces
@onready var mud_slide_explosion_sound: AudioStreamPlayer = $MudSlideExplosionSound
@onready var timer: Timer = $Timer

var _pieces_list: Array[MudPiece] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for item in pieces.get_children():
		if item is MudPiece	:
			_pieces_list.append(item)
			item.reset()

func set_disabled() -> void:
	for piece in _pieces_list:
		piece.reset()
	super()


func set_enabled() -> void:
	super()
	mud_slide_explosion_sound.play()
	timer.start()

func _on_timer_timeout() -> void:
	set_disabled()
