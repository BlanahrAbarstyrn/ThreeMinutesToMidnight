## EnemyTurretPathFollow
extends EnemyBasePathFollow

@export var target_group: String = "player"

@onready var sprite_2d_2: Sprite2D = $Sprite2D2


var target: Node2D


func _ready() -> void:
	target = get_tree().get_first_node_in_group(target_group)
	super()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	sprite_2d.global_rotation = sprite_2d.global_position.angle_to_point(target.global_position)
	

func _on_health_bar_died() -> void:
	SignalHub.emit_boss_boat_gun_died()
	shooter.set_can_shoot(false)
	_set_collision(false)
	SignalHub.emit_spawn_reusable(
		global_position, explosion_scene
	)
	var tween: Tween = create_tween()
	#tween.tween_property(sprite_2d, "modulate", Color("352e32"), 0.5)
	#tween.tween_property(sprite_2d, "self_modulate:a", 0.0, 1.0)
	sprite_2d.hide()
	sprite_2d_2.show()
	sprite_2d_2.self_modulate.a = 0.0
	tween.tween_property(sprite_2d_2, "self_modulate:a", 1.0, 0.5)
