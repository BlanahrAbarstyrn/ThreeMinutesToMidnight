class_name SceneReserve
extends RefCounted

const DEBUG_RESERVE: bool = false

var _usables: Array[Reusables] = []
var _packedScene: PackedScene
var _basket: Node

var qty_active: int:
	get:
		var active: int = 0
		for usable in _usables:
			if usable.its_available: active += 1
		return active

func debug_message(message: String) -> void:
	if DEBUG_RESERVE:
		print("[SceneReserve:%s] %s" % [_packedScene.resource_path, message])

func is_scene_valid() -> void:
	var test_scene = _packedScene.instantiate()
	var is_it_valid = test_scene is Reusables
	test_scene.free()
	assert(is_it_valid, "PackedScene root must extend Reusables: %s" % _packedScene.resource_path)

func _init(start_count: int, scene: PackedScene, basket: Node) -> void:
	_basket = basket
	_packedScene = scene
	
	is_scene_valid()
	
	debug_message("Creating basket with %d usables" % start_count)
	
	for count in range(start_count):
		add_new_usable()

func add_new_usable() -> Reusables:
	var new_usable: Reusables = _packedScene.instantiate()
	_basket.add_child(new_usable)
	_usables.append(new_usable)
	debug_message("add_new_usable() -> New Instance: {%s} :: {%d} total" % [
		new_usable.name, _usables.size()
	])
	return new_usable

func set_next_enabled(new_position: Vector2) -> void:
	debug_message("set_next_enabled() Available: {%d}/{%d} new position {%v}" % [
		qty_active, _usables.size(), new_position
	])
	for usable in _usables:
		if usable.its_available:
			debug_message("set_next_active() Reusing instance: {%s}" % [usable.name])
			usable.global_position = new_position
			usable.set_enabled()
			return
	debug_message("set_next_enabled() needs new usable")
	var another_usable: Reusables = add_new_usable()
	another_usable.global_position = new_position
	another_usable.set_enabled()
