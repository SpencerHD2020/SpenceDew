extends State

@export var dodge_speed: float = 400.0
@export var dodge_duration: float = 0.3

var dodge_timer: float = 0.0
var dodge_direction: Vector2

func enter() -> void:
	dodge_timer = dodge_duration
	
	# Enable invulnerability during dodge (I-frames)
	if player.hurtbox:
		player.hurtbox.set_invulnerable(true)
	
	# Determine dodge direction (based on current input, or last faced direction if we had one)
	dodge_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if dodge_direction == Vector2.ZERO:
		# Fallback if dodging from idle without pressing a direction
		dodge_direction = Vector2.DOWN # Default to dodging down for now
	else:
		dodge_direction = dodge_direction.normalized()

func physics_update(delta: float) -> void:
	dodge_timer -= delta
	
	# Move the player
	player.velocity = dodge_direction * dodge_speed
	player.move_and_slide()
	
	if dodge_timer <= 0.0:
		state_machine.change_state("idle")

func exit() -> void:
	# Disable invulnerability when dodge ends
	if player.hurtbox:
		player.hurtbox.set_invulnerable(false)
