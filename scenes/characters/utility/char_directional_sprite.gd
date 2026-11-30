class_name DirectionalSprite
extends Sprite2D

var input_velocity: Vector2: 
	set = _set_input_velocity;

var _last_facing_direction: Vector2 = Vector2(0, 1);
var _idle_blend_position: String = "parameters/BaseMovement/Idle/blend_position";
var _walk_blend_position: String = "parameters/BaseMovement/Walk/blend_position";

@onready var animation_tree: AnimationTree = $AnimationTree

func _ready():
	animation_tree.advance_expression_base_node = self.get_path();

func _set_input_velocity(value: Vector2) -> void:
	input_velocity = value;
	
	var idle: bool = !input_velocity;
	if !idle:
		_last_facing_direction = input_velocity.normalized();
		
	flip_h = _last_facing_direction.x < 0;
	
	animation_tree.set(_idle_blend_position, _last_facing_direction);
	animation_tree.set(_walk_blend_position, _last_facing_direction);
	# set(_run_blend_position, last_facing_direction);
