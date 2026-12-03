class_name PlayerSprite
extends AnimatedSprite2D

var input_velocity: Vector2: 
	set = _set_input_velocity;

var _last_facing_direction: Vector2 = Vector2(0, 1);

var _hurt: bool = false;
var _hurt_condition: String = "parameters/conditions/hurt";

var _dead: bool = false;
var _dead_condition: String = "parameters/conditions/dead";

var _falling: bool = false;
var _falling_condition: String = "parameters/conditions/falling";

var _attacking: bool = false;
var _attacking_condition: String = "parameters/conditions/attacking";

var _attack_1: bool = false;
var _attack_1_condition: String = "parameters/Attacking/conditions/attack_1"

var _attack_2: bool = false;
var _attack_2_condition: String = "parameters/Attacking/conditions/attack_2"

var _idle_blend_position: String = "parameters/BaseMovement/Idle/blend_position";
var _walk_blend_position: String = "parameters/BaseMovement/Walk/blend_position";
var _hurt_blend_position: String = "parameters/Hurt/blend_position";
var _dead_blend_position: String = "parameters/Dead/blend_position";
var _attack_1_blend_position: String = "parameters/Attacking/Attack_1/blend_position";
var _attack_2_blend_position: String = "parameters/Attacking/Attack_2/blend_position";

var _avoid_flip: bool = false;

@onready var animation_tree: AnimationTree = $AnimationTree

func _ready() -> void:
	animation_tree.active = true;
	animation_tree.advance_expression_base_node = self.get_path();
	
func _physics_process(_delta: float) -> void:
	_hurt = Input.is_action_just_released("force_hurt");
	animation_tree.set(_hurt_condition, _hurt);
	
	_dead = Input.is_action_just_pressed("force_death");
	animation_tree.set(_dead_condition, _dead);
	
	_falling = Input.is_action_just_pressed("force_fall");
	animation_tree.set(_falling_condition, _falling);
	
	animation_tree.set(_attack_1_condition, _attack_1);
	_attack_1 = Input.is_action_just_pressed("attack_1");

	animation_tree.set(_attack_2_condition, _attack_2);
	_attack_2 = Input.is_action_just_pressed("attack_2");
	
	_attacking = _attack_1 or _attack_2;
	animation_tree.set(_attacking_condition, _attacking);

func _set_input_velocity(value: Vector2) -> void:
	input_velocity = value;
	
	var idle: bool = !input_velocity;
	if !idle:
		_last_facing_direction = input_velocity.normalized();
		
	flip_h = not _avoid_flip and _last_facing_direction.x < 0;
	
	animation_tree.set(_idle_blend_position, _last_facing_direction);
	animation_tree.set(_walk_blend_position, _last_facing_direction);
	animation_tree.set(_hurt_blend_position, _last_facing_direction);
	animation_tree.set(_dead_blend_position, _last_facing_direction);
	
	animation_tree.set(_attack_1_blend_position, _last_facing_direction);
	animation_tree.set(_attack_2_blend_position, _last_facing_direction);


func _on_animation_tree_animation_started(anim_name: StringName) -> void:
	if anim_name.ends_with("side_left"):
		_avoid_flip = true;
		flip_h = false;
	else:
		_avoid_flip = false;
	pass # Replace with function body.


func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if anim_name.ends_with("side_left"):
		_avoid_flip = false;
		flip_h = _last_facing_direction.x < 0;
	pass # Replace with function body.
