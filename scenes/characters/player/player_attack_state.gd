class_name PlayerAttackState
extends State

var player: Player = null;
var sprite: PlayerSprite = null;

## Interrupt time is in frames.
const ATTACK_TIMESTEP: float = 1.0 / 30.0;
var attack_1_interrupt: float = 3.0 * ATTACK_TIMESTEP;
var attack_2_interrupt: float = 2.0 * ATTACK_TIMESTEP;

var time_since_last_attack_1: float = 0;
var time_since_last_attack_2: float = 0;

func enter() -> void:
	assert(actor is Player);
	player = actor as Player;
	sprite = player.player_sprite;
	sprite.animation_tree.animation_finished.connect(_on_animation_finished, CONNECT_ONE_SHOT)

	sprite.attack_1 = Input.is_action_just_pressed("attack_1");
	sprite.attack_2 = Input.is_action_just_pressed("attack_2");
	
func exit(_target_state: State) -> void:
	sprite.attack_1 = false;
	sprite.attack_2 = false;
	pass

func process(_delta: float) -> void:
	pass

func physics_process(delta: float) -> void:
	var retriggered: bool = Input.is_action_just_pressed("attack_1");
	if retriggered:
		time_since_last_attack_1 = 0;
	else:
		time_since_last_attack_1 += delta;
		
	if time_since_last_attack_1 <= 0.1:
		if sprite.attack_1 and _interrupt_time_elapsed(attack_1_interrupt):
			sprite.repeat();

	
	## TODO: FIX THIS. We are retriggering too fast due to buffered input.
	retriggered = Input.is_action_just_pressed("attack_2");
	if retriggered:
		time_since_last_attack_2 = 0;
	else:
		time_since_last_attack_2 += delta;

	if time_since_last_attack_2 <= 0.1:
		if sprite.attack_2 and _interrupt_time_elapsed(attack_2_interrupt):
			sprite.repeat();

func unhandled_input(_event: InputEvent) -> void:
	pass

# ----- Internal Utilities
func _interrupt_time_elapsed(interrupt_time: float):
	var elapsed_time: float = sprite.get_elapsed_time();
	return elapsed_time >= interrupt_time;

# ----- Signal Handlers

# TODO - It could be useful to find a way to more generically define signals as transitions, so they can
#        be configured externally along with the rest of a state's transitions
func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name.begins_with("attack"):
		_return_to_previous_state();
		
