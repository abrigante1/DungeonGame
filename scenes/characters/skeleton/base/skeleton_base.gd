class_name SkeletonBase
extends CharacterBody2D

@export var stats: Stats;

@onready var _hurtbox: Hurtbox2D = $Hurtbox2D;
@onready var _directional_sprite: DirectionalSprite = $DirectionalSprite

func _ready() -> void:
	StatsContainer.setup(self, stats, null, _hurtbox);
	
	stats.health_changed.connect(_on_health_changed);
	
func _on_health_changed(_prev_health: int, health: int, _max_health: int):
	if health < _prev_health:
		_directional_sprite._hurt = true;
		if health == 0:
			_directional_sprite._dead = true;
