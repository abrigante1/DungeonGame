class_name Hurtbox2D
extends Area2D

signal hurt(instigator_hitbox: Hitbox2D);

var stats_container: StatsContainer;

func _init() -> void:
	monitoring = false;
	monitorable = true;

func hurt_by(instigator_hitbox: Hitbox2D):
	if instigator_hitbox.get_owner() == get_owner():
		return;
	
	hurt.emit(instigator_hitbox);
	CombatManager.resolve(instigator_hitbox, self);
