class_name PlayerMoveState
extends State

var player: Player = null;

func enter() -> void:
	assert(actor is Player);
	player = actor as Player;
	pass

func exit(_target_state: State) -> void:
	# player.velocity = Vector2.ZERO;
	pass

func process(_delta: float) -> void:
	pass

func physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down");
	player.velocity = direction * player.stats.speed;
	
	if player.velocity != Vector2.ZERO:
		player.move_and_slide();


	
	return

func unhandled_input(_event: InputEvent) -> void:
	pass
