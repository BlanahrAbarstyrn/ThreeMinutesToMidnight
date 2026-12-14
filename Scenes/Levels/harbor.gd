extends TileMapLayer

@onready var broken_ship: TileMapLayer = $BrokenShip


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	broken_ship.hide()
	SignalHub.on_boss_broken.connect(show_broken_ship)


func show_broken_ship() -> void:
	broken_ship.show()
	broken_ship.modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(broken_ship, "modulate:a", 1.0, 1.0)
