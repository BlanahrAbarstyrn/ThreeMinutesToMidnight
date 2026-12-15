extends CheckButton




func _on_toggled(toggled_on: bool) -> void:
	if toggled_on:
		GameData.controller_rumbles_allowed = true
	else:
		GameData.controller_rumbles_allowed = false
