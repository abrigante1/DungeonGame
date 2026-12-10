class_name State
extends RefCounted

var actor: Node;
var state_machine: StateMachine;

func enter() -> void:
	pass

func exit(_target_state: State) -> void:
	pass

func process(_delta: float) -> void:
	pass

func physics_process(_delta: float) -> void:
	pass

func unhandled_input(_event: InputEvent) -> void:
	pass

func _return_to_previous_state() -> void:
	assert(state_machine);
	if state_machine.previous_state == null:
		return;
	
	state_machine.change_state(state_machine.previous_state.get_script());