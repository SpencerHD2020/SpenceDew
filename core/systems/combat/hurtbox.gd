class_name Hurtbox
extends Area2D

## Hurtbox receives damage when hit by a Hitbox
## Attached to entities that can take damage (Player, Enemies, Destructibles)

signal damage_received(amount: float, source_position: Vector2)

@export var health_component: Node  # Reference to health/stats component if needed
@export var is_invulnerable: bool = false

func _ready() -> void:
	# Hurtboxes should be on their own collision layer
	# Layer 4 = Hurtboxes
	collision_layer = 8  # Binary 1000 (layer 4)
	# Don't monitor anything (Hitboxes will detect us)
	collision_mask = 0

func take_damage(amount: float, knockback: float, source_pos: Vector2) -> void:
	if is_invulnerable:
		return
		
	# Emit signal for the parent to handle
	damage_received.emit(amount, source_pos)
	
	# Could also apply knockback here if owner is a CharacterBody2D
	if get_parent() is CharacterBody2D:
		var knockback_dir = (global_position - source_pos).normalized()
		# Store knockback to be applied in physics process
		# (Implementation depends on your character controller)

func set_invulnerable(value: bool) -> void:
	is_invulnerable = value
