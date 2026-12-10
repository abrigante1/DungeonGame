class_name PlayerStateMachine
extends StateMachine

class AttackTransition extends StateMachine.StateTransitionQuery:
	func query(_delta: float) -> bool:
		var attacks: Array[StringName] = ["attack_1", "attack_2"];
			
		for attack in attacks:
			if Input.is_action_just_pressed(attack):
				return true;

		return false;

class MoveTransition extends StateMachine.StateTransitionQuery:
	func query(_delta: float) -> bool:
		var direction: Vector2 = Input.get_vector(
				"move_left",
				"move_right",
				"move_up",
				"move_down"
		);
		
		return direction != Vector2.ZERO;		
	
#######

func _init() -> void: 
	pass

func _ready() -> void:
	# Idle State Setup
	# Idle -> Move (Velocity != 0)
	# Idle -> Attack (Attack Pressed)
	add_transition(PlayerIdleState, PlayerMoveState, MoveTransition.new());
	add_transition(PlayerIdleState, PlayerAttackState, AttackTransition.new());
	
	# Move State Setup
	# Move -> Idle (Velocity == 0)
	# Move -> Attack (Attack Pressed)
	add_transition(PlayerMoveState, PlayerIdleState, MoveTransition.new(true));
	add_transition(PlayerMoveState, PlayerAttackState, AttackTransition.new());

	# Transition to Default
	change_state(PlayerIdleState);