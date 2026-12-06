class_name Hitbox2D
extends Area2D

signal hit(victim_hurtbox: Hurtbox2D);

## When true, this hitbox can only hit a single enemy at a time.
@export var one_shot: bool = false;

var stats_container: StatsContainer;

var _has_hit: bool = false;

func _init() -> void:
	monitoring = true;
	monitorable = false;
	area_entered.connect(_on_area_entered);
	
# ---- Public Utilities

func reset() -> void:
	_has_hit = false;
		
# ---- Signal Handlers
	
func _on_area_entered(area: Area2D) -> void:
	if area is not Hurtbox2D:
		return;
	
	if one_shot:
		if _has_hit:
			return;
		_has_hit = true; 
	
	var victim_hurtbox: Hurtbox2D = area as Hurtbox2D;
	victim_hurtbox.hurt_by(self);
	hit.emit(victim_hurtbox);
