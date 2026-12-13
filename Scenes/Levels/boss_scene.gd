## BossScene
extends Node2D

@onready var rescue_boat: RescueBoat = $RescueBoat


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rescue_boat.boss_scene_margin_change()
