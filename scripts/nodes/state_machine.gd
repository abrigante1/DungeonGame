class_name StateMachine
extends Node

# ----- Inner Utility Classes

class StateTransitionQuery extends RefCounted:
	var negate_evaluation: bool = false;

	func _init(_negate_evaluation: bool = false):
		negate_evaluation = _negate_evaluation;
	
	func query(_delta: float) -> bool:
		return false;

class StateTransitions extends RefCounted:
	var to: Dictionary[StateTransitionQuery, GDScript]; 

	func add(transition_query: StateTransitionQuery, target_state: GDScript):
		if to.has(transition_query):
			push_error("Attempting to insert multiple transitions into the same state.");
			return;
		
		to.set(transition_query, target_state);
		
# ----- State Machine Implementation

signal state_changed(previous_state: State, current_state: State);

var current_state: State;
var previous_state: State;

var _transitions: Dictionary[GDScript, StateTransitions];

@onready var parent := get_parent();

func _ready() -> void: 
	pass;

func _process(delta: float) -> void:
	if current_state:
		current_state.process(delta);
		
		
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_process(delta);
		_check_transition(get_physics_process_delta_time());
		
func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.unhandled_input(event);
		
		
func _check_transition(delta: float) -> void:
	assert(current_state);
	
	var state_transitions: StateTransitions = _transitions.get(current_state.get_script());
	if state_transitions != null:
		for transition_query in state_transitions.to:
			var query_result := transition_query.query(delta) ;
			if transition_query.negate_evaluation:
				query_result = !query_result;
						
			if query_result:
				change_state(state_transitions.to[transition_query]);
				return; # Transitions evaluate linearly.
				
	
# ----- State Machine User API				
		
func add_transition(starting_state: GDScript, target_state: GDScript, query: StateTransitionQuery):
	var state_transitions: StateTransitions = _transitions.get_or_add(starting_state, StateTransitions.new());
	state_transitions.add(query, target_state);
		
func change_state(state_class: GDScript) -> State:
	var target_state: State = (state_class.new() as State);
	if not target_state:
		push_error("FSM: Class '%s' does not extend State." % state_class);
		return null;

	previous_state = current_state;	
	if previous_state:
		previous_state.exit(target_state);
	
	current_state = target_state;
	current_state.actor = parent;
	current_state.state_machine = self;
	current_state.enter();
	state_changed.emit(previous_state, current_state);

	return current_state;
