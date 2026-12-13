## ReusablesBasket
extends Node

@export var test_scene: PackedScene

var _baskets: Dictionary[PackedScene, SceneReserve] = {}

func _unhandled_input(_event: InputEvent) -> void:
	return
	#if _event.is_action_pressed("test"):
		#spawn_reusable(
			#Vector2(
				#randf_range(100, 1100),
				#-200,
			#),
			#test_scene
		#)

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
