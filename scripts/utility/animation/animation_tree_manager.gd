class_name AnimationTreeManager
extends AnimationTree

var last_facing_direction: Vector2 = Vector2(0, 1)

var _idle_blend_position: String = "parameters/BaseMovement/Idle/blend_position";
var _walk_blend_position: String = "parameters/BaseMovement/Walk/blend_position";
# var _run_blend_position: String  = "parameters/BaseMovement/Run/blend_position";

func _physics_process(_delta: float) -> void:
	var base_node: Node = get_node(advance_expression_base_node);
	if base_node is CharacterBody2D:
		var character_body := base_node as CharacterBody2D;
		var idle: bool = !character_body.velocity;
		if !idle:
			last_facing_direction = character_body.velocity.normalized();
			
		set(_idle_blend_position, last_facing_direction);
		set(_walk_blend_position, last_facing_direction);
		# set(_run_blend_position, last_facing_direction);
