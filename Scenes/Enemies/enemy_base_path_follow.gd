class_name EnemyBasePathFollow
extends PathFollow2D

@export var _speed: float = 100.0
@export var explosion_scene: PackedScene
@export var spawn_homingbird_scene: PackedScene
@export var spawn_homingbird_chance: float = 0.3
@export var spawn_firework_pickup: PackedScene
@export var spawn_firework_chance: float = 0.5
@export var spawn_powder_scene: PackedScene
@export var spawn_powder_chance: float = 0.6

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var health_bar: HealthBar = $HealthBar
@onready var shooter: Node2D = $Shooter
@onready var hit_box: HitBox = $HitBox


var _can_collide: bool = true

func _ready() -> void:
	_set_collision(true)
	add_to_group("phase_cleanup")

func _physics_process(delta: float) -> void:
	progress += _speed * delta
	if progress_ratio > 0.99:
		queue_free()

func _set_collision(can_collide) -> void:
	_can_collide = can_collide
	if !can_collide:
		hit_box.set_deferred("monitoring", false)
		hit_box.set_deferred("monitorable", false)
	else:
		hit_box.set_deferred("monitoring", true)
		hit_box.set_deferred("monitorable", true)

func create_scene_chance(scene: PackedScene, chance: float) -> void:
	if scene and randf() < chance:
		SignalHub.emit_spawn_reusable(global_position, scene)

func create_firework_scene(scene: PackedScene, chance: float) -> void:
	if scene and randf() < chance:
		SignalHub.emit_spawn_reusable(global_position, scene)

func _on_hit_box_hit(damage: int) -> void:
	health_bar.take_damage(damage)

func _on_health_bar_died() -> void:
	shooter.set_can_shoot(false)
	_set_collision(false)
	SignalHub.emit_spawn_reusable(
		global_position, explosion_scene
	)
	create_scene_chance(spawn_homingbird_scene, spawn_homingbird_chance)
	create_scene_chance(spawn_powder_scene, spawn_powder_chance)
	create_firework_scene(spawn_firework_pickup, spawn_firework_chance)
	var tween: Tween = create_tween()
	tween.tween_property(sprite_2d, "modulate", Color("352e32"), 0.5)
	tween.tween_property(sprite_2d, "self_modulate:a", 0.0, 1.0)
	
	# :a (in "self_modulate:a") selects the alpa channel of the self_modulate color, so the tween
	# changes only transparency and leaves red, green and blue values unchanged
	# since 0.0 is a number, not using :a would result in a type mismatch
	
	tween.tween_callback(queue_free)
