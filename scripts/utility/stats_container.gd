class_name StatsContainer
extends RefCounted

var stats: Stats;
var owner_entity: Node2D;

static func setup(_owner_entity: Node2D, _stats: Stats, _hitbox2d: Hitbox2D, _hurtbox2d: Hurtbox2D) -> StatsContainer:
	var stats_container := StatsContainer.new(_owner_entity, _stats);

	if _hitbox2d:
		_hitbox2d.stats_container = stats_container;

	if _hurtbox2d:
		_hurtbox2d.stats_container = stats_container;
		
	return stats_container;

func _init(_owner_entity: Node2D, _stats: Stats) -> void:
	owner_entity = _owner_entity;
	stats = _stats;
