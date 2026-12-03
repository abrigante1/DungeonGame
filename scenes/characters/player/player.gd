class_name Player
extends CharacterBody2D

@export var speed: float = 100.0; 

@onready var player_sprite: PlayerSprite = $PlayerSprite

func _physics_process(delta: float) -> void:
	# Move
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	velocity = direction * speed;
	if velocity != Vector2.ZERO:
		move_and_slide();
	
	# Update Sprite
	player_sprite.input_direction = velocity.normalized();
