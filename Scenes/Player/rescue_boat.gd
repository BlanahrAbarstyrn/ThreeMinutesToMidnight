class_name RescueBoat
extends Node2D

@onready var rescue_boat_movement: Node = $RescueBoatMovement
@onready var hit_sound: AudioStreamPlayer = $HitSound

func _ready() -> void:
	add_to_group("phase_cleanup")

func boss_scene_margin_change() -> void:
	rescue_boat_movement.top_margin = 285.0

func _on_hit_box_hit(loss: int) -> void:
	SignalHub.emit_player_take_loss(loss)
	if GameData.controller_rumbles_allowed == true:
		Input.start_joy_vibration(0, 1.0, 1.0, 0.25)
	
	# added to improve player perceived hit experience
	# for non-controller / rumbles off
	hit_sound.play()
