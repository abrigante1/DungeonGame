class_name PlayerAttackState
extends State

var player: Player = null;
var sprite: PlayerSprite = null;

## Interrupt time is in frames.
var interrupt_timer: Timer = Timer.new();
var attack_1_interrupt: float = 1;
var attack_2_interrupt: float = 1;

var _in_attack_1: bool = false;
var _in_attack_2: bool = false;

func enter() -> void:
	assert(actor is Player);
	player = actor as Player;
	sprite = player.player_sprite;
	sprite.animation_tree.animation_finished.connect(_on_animation_finished, CONNECT_ONE_SHOT)
	interrupt_timer.start(attack_1_interrupt + attack_2_interrupt)
	
func exit(_target_state: State) -> void:
	pass

func process(_delta: float) -> void:
	sprite.attack_1 = Input.is_action_just_pressed("attack_1");
	if _interrupt_time_elapsed(attack_1_interrupt) and _in_attack_1 and sprite.attack_1:
		sprite.repeat();
	_in_attack_1 = sprite.attack_1;

	sprite.attack_2 = Input.is_action_just_pressed("attack_2");
	if _interrupt_time_elapsed(attack_2_interrupt) and _in_attack_2 and sprite.attack_2:
		sprite.repeat();
	_in_attack_2 = sprite.attack_2;

func physics_process(_delta: float) -> void:
	pass

func unhandled_input(_event: InputEvent) -> void:
	pass

# ----- Internal Utilities
func _interrupt_time_elapsed(interrupt_time: float):
	var elapsed_time: float = interrupt_timer.wait_time - interrupt_timer.time_left;
	return elapsed_time <= interrupt_time;

# ----- Signal Handlers

# TODO - It could be useful to find a way to more generically define signals as transitions, so they can
#        be configured externally along with the rest of a state's transitions
func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name.begins_with("attack"):
		_return_to_previous_state();
		
