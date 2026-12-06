class_name CombatManager

static func resolve(instigator: Hitbox2D, victim: Hurtbox2D):
	if instigator.stats_container == null:
		return;
	
	if victim.stats_container == null:
		return;

	var instigator_stats: Stats = instigator.stats_container.stats;
	var victim_stats: Stats = victim.stats_container.stats;
	
	var damage_dealt: int = instigator_stats.attack - victim_stats.defense;
	victim_stats.health -= damage_dealt;
	return;
