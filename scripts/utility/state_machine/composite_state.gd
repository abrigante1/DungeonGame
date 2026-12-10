class_name CompositeState
extends State

# TODO - Figure out how to implement a composite state, so we can support Hierarchical State Machines.
#        Realistically, I think I need the StateMachine class itself to somehow become a State, and then
#        have some top level container node just hold a reference to the Root StateMachine, calling it's functions.

signal state_changed(previous_state: State, current_state: State);

var current_state: State;

func process(delta: float) -> void:
	if current_state:
		current_state.process(delta);

func physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_process(delta);

func unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.unhandled_input(event);

func change_state(state_class: GDScript) -> State:
	var target_state: State = (state_class.new() as State);
	if not target_state:
		push_error("CompositeState: Class '%s' does not extend State." % state_class);
		return null;

	if target_state == self:
		push_error("CompositeState: Recursive state changes are prohibited (%s -> %s)" % [current_state, target_state])
		return null;
	
	var previous_state: State = current_state;
	current_state = target_state;
	current_state.actor = actor;
	current_state.enter();
	state_changed.emit(previous_state, current_state);

	return target_state;
