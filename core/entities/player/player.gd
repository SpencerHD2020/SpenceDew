extends CharacterBody2D
class_name Player

@onready var state_machine: StateMachine = $StateMachine

func _ready() -> void:
	# Initialize the state machine and pass 'self' (the player) to it
	if state_machine:
		state_machine.init(self)


