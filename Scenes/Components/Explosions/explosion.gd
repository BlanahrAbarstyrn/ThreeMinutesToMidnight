class_name Explosion
extends Reusables

@export var cpu_particles_2d: CPUParticles2D
@export var explosion_sound: AudioStreamPlayer

func set_enabled() -> void:
	super()
	cpu_particles_2d.restart()
	explosion_sound.play()

func _on_explosion_sound_finished() -> void:
	set_disabled()
