class_name State
extends Node

# Reference to the state machine
var state_machine: StateMachine

# Reference to the player (assigned when StateMachine initializes)
var player: Player

func enter() -> void:
	pass

func exit() -> void:
	pass

# Called during _process
func update(_delta: float) -> void:
	pass

# Called during _physics_process
func physics_update(_delta: float) -> void:
	pass

# Called when an input event happens
func handle_input(_event: InputEvent) -> void:
	pass
