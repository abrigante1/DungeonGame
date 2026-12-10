class_name Player
extends CharacterBody2D

@export var stats: Stats;

@onready var player_sprite: PlayerSprite = $PlayerSprite
@onready var debug_label: Label = $Label;
@onready var hitbox2d: Hitbox2D = $Hitbox2D;
@onready var hurtbox2d: Hurtbox2D = $Hurtbox2D;
@onready var state_machine: PlayerStateMachine = $PlayerStateMachine

func _ready() -> void:
	StatsContainer.setup(self, stats, hitbox2d, hurtbox2d);
	
	state_machine.state_changed.connect(
			func(_previous_state: State, current_state: State):
						debug_label.text = (current_state.get_script() as GDScript).get_global_name();
	)
	
	
func _physics_process(delta: float) -> void:

	# Update Sprite
	player_sprite.input_direction = velocity.normalized();

	