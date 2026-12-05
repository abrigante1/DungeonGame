class_name SkeletonBase
extends CharacterBody2D

@export var stats: Stats;

func _ready() -> void:
	stats.health_changed.connect(_health_changed);
	
	
func _health_changed(_prev_health: int, health: int, _max_health: int):
	if health == 0:
		queue_free();