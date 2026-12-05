class_name SkeletonBase
extends CharacterBody2D

@export var stats: Stats;

@onready var _hitbox: Hitbox2D = $Hitbox2D;
@onready var _directional_sprite: DirectionalSprite = $DirectionalSprite

func _ready() -> void:
	stats.health_changed.connect(_on_health_changed);
	_hitbox.area_entered.connect(_on_area_entered);
	
	
func _on_health_changed(_prev_health: int, health: int, _max_health: int):
	_directional_sprite._hurt = true;
	if health == 0:
		_directional_sprite._dead = true;
		# _directional_sprite.animation_tree.animation_finished.connect(
		# func(anim_name: StringName):
		# 		if anim_name.begins_with("dead_"):
		# 			queue_free();
		# );
		
func _on_area_entered(area: Area2D):
	if area is Hurtbox2D:
		stats.health -= 1;
