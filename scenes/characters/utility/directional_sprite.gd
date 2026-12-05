@tool
class_name DirectionalSprite
extends Sprite2D

enum ActiveAtlas { IDLE, WALK, HURT, DEATH };

@export var variants: Array[DirectionalSpriteVariantSet];
@export var randomize_variants: bool = false;
@export var active_variant: int = 0:
	set = _set_active_variant;

@export var active_atlas: ActiveAtlas:
	set = _set_active_atlas;

var input_velocity: Vector2: 
	set = _set_input_velocity;

var _last_facing_direction: Vector2 = Vector2(0, 1);

var _hurt: bool = false;
var _force_hurt: bool = false;
var _hurt_condition: String = "parameters/conditions/hurt";

var _dead: bool = false;
var _dead_condition: String = "parameters/conditions/dead";

var _idle_blend_position: String = "parameters/BaseMovement/Idle/blend_position";
var _walk_blend_position: String = "parameters/BaseMovement/Walk/blend_position";
var _hurt_blend_position: String = "parameters/Hurt/blend_position";
var _dead_blend_position: String = "parameters/Dead/blend_position";

@onready var animation_tree: AnimationTree = $AnimationTree

func _ready() -> void:
	animation_tree.active = true;
	animation_tree.advance_expression_base_node = self.get_path();
	if randomize_variants:
		active_variant = randi_range(0, variants.size() - 1);
	
# DEBUG!!
func _physics_process(_delta: float) -> void:
	if not Engine.is_editor_hint():
		_hurt = Input.is_action_just_released("force_hurt") or _force_hurt;
		animation_tree.set(_hurt_condition, _hurt);
		_force_hurt = false;
		
		_dead = Input.is_action_just_pressed("force_death");
		animation_tree.set(_dead_condition, _dead);
	
func _set_active_variant(value: int) -> void:
	active_variant = clamp(value, 0, variants.size());
	if active_variant == variants.size():
		return;
		
	_set_active_atlas(active_atlas);

func _set_active_atlas(value: ActiveAtlas) -> void:
	var variant_set: DirectionalSpriteVariantSet = variants[active_variant];
	
	active_atlas = value;
	match active_atlas:
		ActiveAtlas.IDLE:
			texture = variant_set.idle_atlas;
		ActiveAtlas.WALK:
			texture = variant_set.walk_atlas;
		ActiveAtlas.HURT:
			texture = variant_set.hurt_atlas;
		ActiveAtlas.DEATH:
			texture = variant_set.death_atlas;

func _set_input_velocity(value: Vector2) -> void:
	input_velocity = value;
	
	var idle: bool = !input_velocity;
	if !idle:
		_last_facing_direction = input_velocity.normalized();
		
	flip_h = _last_facing_direction.x < 0;
	
	animation_tree.set(_idle_blend_position, _last_facing_direction);
	animation_tree.set(_walk_blend_position, _last_facing_direction);
	animation_tree.set(_hurt_blend_position, _last_facing_direction);
	animation_tree.set(_dead_blend_position, _last_facing_direction);

func _on_area_2d_area_entered(area: Area2D) -> void:
	_force_hurt = true;	
	pass # Replace with function body.
