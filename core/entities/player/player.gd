extends CharacterBody2D
class_name Player

@onready var state_machine: StateMachine = $StateMachine
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var melee_hitbox: Hitbox = $MeleeHitbox

# Player stats
@export var max_health: float = 100.0
var current_health: float = 100.0

func _ready() -> void:
	current_health = max_health
	
	# Set hitbox owner to prevent self-damage
	if melee_hitbox:
		melee_hitbox.owner_entity = self
	
	# Initialize the state machine and pass 'self' (the player) to it
	if state_machine:
		state_machine.init(self)
		
		# Pass hitbox reference to attack state
		var attack_state = state_machine.states.get("attack")
		if attack_state:
			attack_state.melee_hitbox = melee_hitbox
	
	# Connect hurtbox damage signal
	if hurtbox:
		hurtbox.damage_received.connect(_on_damage_received)

func _on_damage_received(amount: float, source_position: Vector2) -> void:
	current_health -= amount
	print("Player took ", amount, " damage! Health: ", current_health, "/", max_health)
	
	# TODO: Play hurt animation/sound
	# TODO: Apply knockback
	
	if current_health <= 0:
		_on_death()

func _on_death() -> void:
	print("Player died!")
	# TODO: Implement death state/game over
	# For now, respawn
	current_health = max_health
	position = Vector2.ZERO  # Reset position


