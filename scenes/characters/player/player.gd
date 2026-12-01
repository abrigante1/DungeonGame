class_name Player
extends CharacterBody2D

@export var speed: float = 100.0; 
@export var use_thief: bool = false;

@onready var thief_sprite: DirectionalSprite = $ThiefSprite;
@onready var prototype_sprite: DirectionalSprite = $PrototypeSprite;

var directional_sprite: DirectionalSprite;

func _process(_delta: float) -> void:
	if use_thief:
		prototype_sprite.visible = false;
		thief_sprite.visible = true;
		directional_sprite = thief_sprite;
	else:
		prototype_sprite.visible = true;
		thief_sprite.visible = false;
		directional_sprite = prototype_sprite;
		
func _physics_process(delta: float) -> void:
	if not directional_sprite:
		return;

	directional_sprite = thief_sprite if use_thief else prototype_sprite;
	
	
	# Move
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	velocity = direction * speed * delta;
	if velocity != Vector2.ZERO:
		move_and_collide(velocity);
	
	# Update Sprite
	directional_sprite.input_velocity = velocity;
