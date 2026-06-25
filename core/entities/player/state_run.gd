extends State

@export var walk_speed: float = 150.0
@export var sprint_speed: float = 250.0

func enter() -> void:
	pass

func physics_update(_delta: float) -> void:
	# Priority 1: Check attack
	if Input.is_action_just_pressed("attack"):
		state_machine.change_state("attack")
		return
	
	# Priority 2: Check dodge
	if Input.is_action_just_pressed("dodge"):
		state_machine.change_state("dodge")
		return

	# Priority 3: Check movement
	var move_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if move_dir == Vector2.ZERO:
		state_machine.change_state("idle")
		return
		
	# Check if we are holding the sprint button
	var current_speed = sprint_speed if Input.is_action_pressed("sprint") else walk_speed
		
	player.velocity = move_dir * current_speed
	player.move_and_slide()
