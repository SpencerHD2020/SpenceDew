extends State

func enter() -> void:
	player.velocity = Vector2.ZERO

func physics_update(_delta: float) -> void:
	# Let states handle their own escape logic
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
	if move_dir != Vector2.ZERO:
		state_machine.change_state("run")
