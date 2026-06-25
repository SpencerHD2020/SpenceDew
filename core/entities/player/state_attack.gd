extends State

## Attack state handles melee combat
## Plays attack animation, activates hitbox, then returns to idle/run

@export var attack_duration: float = 0.4  # How long the attack animation takes
@export var attack_speed: float = 50.0     # Slight movement during attack
@export var hitbox_start: float = 0.15     # When to activate hitbox (seconds into attack)
@export var hitbox_duration: float = 0.15  # How long hitbox stays active

var attack_timer: float = 0.0
var hitbox_active: bool = false
var attack_direction: Vector2 = Vector2.DOWN

# References to hitbox (will be set from player node)
var melee_hitbox: Hitbox

func enter() -> void:
	attack_timer = attack_duration
	hitbox_active = false
	
	# Determine attack direction based on movement input or last faced direction
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_dir != Vector2.ZERO:
		attack_direction = input_dir.normalized()
	# Otherwise keep the last attack_direction
	
	# TODO: Play attack animation based on direction
	# player.animation_player.play("attack_" + get_direction_string())
	
	print("--- Attack started in direction: ", attack_direction)

func physics_update(delta: float) -> void:
	attack_timer -= delta
	
	# Activate hitbox at the right time
	if !hitbox_active and attack_timer <= (attack_duration - hitbox_start):
		activate_hitbox()
	
	# Deactivate hitbox after duration
	if hitbox_active and attack_timer <= (attack_duration - hitbox_start - hitbox_duration):
		deactivate_hitbox()
	
	# Slight forward movement during attack (optional, feels more dynamic)
	player.velocity = attack_direction * attack_speed
	player.move_and_slide()
	
	# Return to appropriate state when attack finishes
	if attack_timer <= 0.0:
		deactivate_hitbox()
		
		# Check if player is moving to decide next state
		var move_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
		if move_dir != Vector2.ZERO:
			state_machine.change_state("run")
		else:
			state_machine.change_state("idle")

func exit() -> void:
	deactivate_hitbox()

func activate_hitbox() -> void:
	if melee_hitbox:
		hitbox_active = true
		melee_hitbox.monitoring = true
		
		# Position hitbox in front of player based on attack direction
		var hitbox_offset = attack_direction * 60.0  # Distance from player center
		melee_hitbox.position = hitbox_offset
		
		# Rotate hitbox to face attack direction (if using shaped collision)
		melee_hitbox.rotation = attack_direction.angle()
		
		print("--- Hitbox activated")

func deactivate_hitbox() -> void:
	if melee_hitbox and hitbox_active:
		hitbox_active = false
		melee_hitbox.monitoring = false
		print("--- Hitbox deactivated")

func get_direction_string() -> String:
	# Helper to determine animation direction
	if abs(attack_direction.x) > abs(attack_direction.y):
		return "right" if attack_direction.x > 0 else "left"
	else:
		return "down" if attack_direction.y > 0 else "up"
