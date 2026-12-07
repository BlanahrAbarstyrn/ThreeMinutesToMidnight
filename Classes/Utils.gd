class_name Utils


# function is static so instance of SpaceUtils not needed
static func set_start_timer(timer: Timer, target: float, variance: float = 0.0) ->void:
	timer.start(target + randf_range(-variance, variance))
