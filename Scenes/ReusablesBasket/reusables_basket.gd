extends Node

@export var test_scene: PackedScene
@export var start_x_range: float = 400.0
@export var end_x_range: float = 1000.0
@export var start_y_range: float = 300.0
@export var end_y_range: float = 700.0

var _baskets: Dictionary[PackedScene, SceneReserve] = {}

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("test"):
		spawn_reusable(
			Vector2(
				randf_range(start_x_range, end_x_range),
				randf_range(start_y_range, end_y_range),
			),
			test_scene
		)

func _ready() -> void:
	SignalHub.spawn_reusable.connect(spawn_reusable)

func spawn_reusable(position: Vector2, scene: PackedScene) -> void:
	call_deferred("spawn_deferred", position, scene)

func spawn_deferred(position: Vector2, scene: PackedScene) -> void:
	if !_baskets.has(scene):
		var new_basket: SceneReserve = SceneReserve.new(5, scene, self)
		_baskets[scene] = new_basket
	_baskets[scene].set_next_enabled(position)
	
	## used to test prior to adding multiple basket functionality
	#var new_scene: Reusables = scene.instantiate()
	#new_scene.global_position = position
	#add_child(new_scene)
	#new_scene.set_active()
