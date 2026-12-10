class_name PlayerIdleState
extends State

var player: Player = null;

# ----- State API

func enter() -> void:
	player = actor as Player;
	assert(player);
	
	player.velocity = Vector2.ZERO;

func process(_delta: float) -> void:
	pass;

func physics_process(_delta: float) -> void:
	pass;
	
func unhandled_input(event: InputEvent) -> void:
	pass;