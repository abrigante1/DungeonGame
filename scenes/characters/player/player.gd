class_name Player
extends CharacterBody2D

@export var speed: float = 100.0; 

@onready var directional_sprite: DirectionalSprite = $DirectionalSprite

func _physics_process(delta: float) -> void:
	# Move
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	velocity = direction * speed * delta;
	if velocity != Vector2.ZERO:
		move_and_collide(velocity);
	
	# Update Sprite
	directional_sprite.input_velocity = velocity;
