
## EnemySubmarinePathFollow
extends EnemyBasePathFollow


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	hit_box.damage_dealt = randi_range(1, 25)
