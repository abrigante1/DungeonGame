class_name Stats
extends Resource

signal health_changed(prev_health: int, new_health: int, max_health: int);

@export var base_max_health: int = 5;
@export var base_defense: int = 0;
@export var base_attack: int = 1;
@export var base_speed: int = 100;

var max_health: int:
	set = _set_max_health;
	
var health: int:
	set = _set_health;

var defense: int;
var attack: int;
var speed: int;

func _init() -> void:
	_setup_stats.call_deferred();

# ----- Core Utilities

func _setup_stats() -> void:
	_recalculate_stats();
	health = max_health;

func _recalculate_stats() -> void:
	max_health = base_max_health;
	defense = base_defense;
	attack = base_attack;
	speed = base_speed;
	
# ----- Setters
	
func _set_max_health(new_max_health: int) -> void:	
	max_health = clamp(max_health, 0, new_max_health);
	health = clamp(health, 0, max_health);
		
func _set_health(new_health: int) -> void:
	if health != new_health:
		var prev_health: int = health;
		health = clamp(health, 0, max_health);
		health_changed.emit(prev_health, health, max_health);
			
	