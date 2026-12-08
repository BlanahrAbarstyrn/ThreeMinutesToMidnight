class_name RescueBoat
extends Node2D

func _on_hit_box_hit(loss: int) -> void:
	SignalHub.emit_player_take_loss(loss)
