class_name Player
extends CharacterBody2D

@export var stats: Stats;

@onready var player_sprite: PlayerSprite = $PlayerSprite
@onready var hitbox2d: Hitbox2D = $Hitbox2D;
@onready var hurtbox2d: Hurtbox2D = $Hurtbox2D;

func _ready() -> void:
	StatsContainer.setup(self, stats, hitbox2d, hurtbox2d);

func _physics_process(delta: float) -> void:
	# Move
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	velocity = direction * stats.speed;
	if velocity != Vector2.ZERO:
		move_and_slide();
	
	# Update Sprite
	player_sprite.input_direction = velocity.normalized();
