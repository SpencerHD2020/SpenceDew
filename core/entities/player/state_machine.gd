class_name StateMachine
extends Node

@export var initial_state: State

var current_state: State
var states: Dictionary = {}

func init(player: Player) -> void:
	# Configure all children states
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
			child.player = player
			
	print("--- State Machine initialized with states: ", states.keys())
	
	if initial_state:
		initial_state.enter()
		current_state = initial_state
		print("--- Started in state: ", initial_state.name.to_lower())

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func change_state(new_state_name: String) -> void:
	var state_name = new_state_name.to_lower()
	if not states.has(state_name):
		print("ERROR: State Machine tried to change to missing state: ", state_name, " - Did you name the node exactly 'Dodge'?")
		return
		
	if current_state and current_state.name.to_lower() == state_name:
		return # Do not restart the same state
		
	if current_state:
		current_state.exit()
		
	current_state = states[state_name]
	print("---> Changed to state: ", state_name)
	current_state.enter()
