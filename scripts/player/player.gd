class_name Player
extends CharacterBody2D

@export var speed: float = 100.0; 

func _physics_process(delta: float) -> void:
	# Move
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	velocity = direction * speed * delta;
	if direction != Vector2.ZERO:
		$Sprite2D.flip_h = direction.x < 0;
		move_and_collide(velocity);
