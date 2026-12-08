class_name Projectile
extends Reusables

@export var explosion_scene: PackedScene
@export var explosion_margin: float = 10.0
@export var life_timer: Timer
@export var hit_box: HitBox

var _object_movement: ObjectMovement

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is ObjectMovement:
			_object_movement = child
			break
	assert(_object_movement, "No object_movement_targeted for projectile")

func set_enabled() -> void:
	super()
	_object_movement.setup_velocity()
	life_timer.start()
	hit_box.reset()

func explode(collider_position: Vector2) -> void:
	if !explosion_scene: return
	var direction: Vector2 = global_position.direction_to(collider_position)
	var explosion_position: Vector2 = global_position + direction * explosion_margin
	SignalHub.emit_spawn_reusable(
		explosion_position, explosion_scene
	)

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	## Toggle Visibility to Hide in HomingBirdProjectile to mute signal
	## HomingBird to stay active until LifeTimer runs out or is shot
	if visible:
		set_disabled()

func _on_life_timer_timeout() -> void:
	set_disabled()

func _on_hit_box_died(collided_with: Area2D) -> void:
	explode(collided_with.global_position)
	set_disabled()
