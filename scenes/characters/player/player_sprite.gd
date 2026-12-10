class_name PlayerSprite
extends AnimatedSprite2D

# ----- Inner Classes
class AnimationCondition:
	var condition_path: String;
	var condition: bool;
	
	func _init(path: String, initial_state: bool = false) -> void:
		condition_path = path;
		condition = initial_state;
		
	func get_value() -> bool:
		return condition;	
		
	func update_condition(new_state: bool) -> void:
		condition = new_state;
		
	func apply_condition(animation_tree: AnimationTree) -> void:
		animation_tree.set(condition_path, condition);
		
	func update_and_apply_condition(new_state: bool, animation_tree: AnimationTree) -> void:
		update_condition(new_state);
		apply_condition(animation_tree);
		
	func apply_and_update_condition(new_state: bool, animation_tree: AnimationTree) -> void:
		apply_condition(animation_tree);
		update_condition(new_state);

# ----- Input State
var input_direction: Vector2: 
	set = _set_input_direction;
	
var attack_1: bool = false;
var attack_2: bool = false;

# ----- Animation Parameters
var _hurt_condition := AnimationCondition.new("parameters/conditions/hurt");
var _dead_condition := AnimationCondition.new("parameters/conditions/dead");
var _fall_condition := AnimationCondition.new("parameters/conditions/falling");
var _attacking_condition := AnimationCondition.new("parameters/conditions/attacking");
var _attack_1_condition  := AnimationCondition.new("parameters/Attacking/conditions/attack_1");
var _attack_2_condition  := AnimationCondition.new("parameters/Attacking/conditions/attack_2");

var _idle_blend_position: String = "parameters/BaseMovement/Idle/blend_position";
var _walk_blend_position: String = "parameters/BaseMovement/Walk/blend_position";
var _hurt_blend_position: String = "parameters/Hurt/blend_position";
var _dead_blend_position: String = "parameters/Dead/blend_position";
var _attack_1_blend_position: String = "parameters/Attacking/Attack_1/blend_position";
var _attack_2_blend_position: String = "parameters/Attacking/Attack_2/blend_position";

# ----- Sprite State
var _last_facing_direction: Vector2 = Vector2(0, 1);
var _playback_control: AnimationNodeStateMachinePlayback;


# ----- Tree Dependencies
@onready var animation_tree: AnimationTree = $AnimationTree


# ----- Setters

func _set_input_direction(value: Vector2) -> void:
	assert(value.is_zero_approx() or value.is_normalized());
	
	input_direction = value;
	var idle: bool = !input_direction;
	if !idle:
		_last_facing_direction = input_direction;
		
	animation_tree.set(_idle_blend_position, _last_facing_direction);
	animation_tree.set(_walk_blend_position, _last_facing_direction);
	animation_tree.set(_hurt_blend_position, _last_facing_direction);
	animation_tree.set(_dead_blend_position, _last_facing_direction);
	
	animation_tree.set(_attack_1_blend_position, _last_facing_direction);
	animation_tree.set(_attack_2_blend_position, _last_facing_direction);

# ----- Overrides

func _ready() -> void:
	animation_tree.active = true;
	animation_tree.advance_expression_base_node = self.get_path();
	_playback_control = animation_tree.get("parameters/playback");
	
func _physics_process(_delta: float) -> void:
	_update_animation();
	
# ----- Public Utility

## Returns the time elapsed in the current animation
func get_elapsed_time() -> float:
	return _playback_control.get_current_play_position();

func repeat() -> void:
	_playback_control.start(_playback_control.get_current_node());
	
# ----- Internal Utility

func _update_animation() -> void:
	_hurt_condition.update_and_apply_condition(
		Input.is_action_just_pressed("force_hurt"), 
		animation_tree
	);
	
	_dead_condition.update_and_apply_condition(
		Input.is_action_just_pressed("force_death"), 
		animation_tree
	);
	
	_fall_condition.update_and_apply_condition(
		Input.is_action_just_pressed("force_fall"), 
		animation_tree
	);

	_attacking_condition.update_and_apply_condition(
			attack_1 or attack_2,
			animation_tree
	);

	_attack_1_condition.update_and_apply_condition(
		attack_1, 
		animation_tree
	);
	
	_attack_2_condition.update_and_apply_condition(
		attack_2, 
		animation_tree
	);



