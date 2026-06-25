class_name Hitbox
extends Area2D

## Hitbox deals damage when it overlaps with a Hurtbox
## Used for melee attacks, projectiles, and AOE magic

@export var damage: float = 10.0
@export var knockback_force: float = 200.0

# Optional: Specify who can be hit (useful for avoiding friendly fire)
@export_flags("Player", "Enemy", "Neutral") var can_hit_layers: int = 0

# Reference to the entity that owns this hitbox (to prevent self-damage)
var owner_entity: Node = null

func _ready() -> void:
	# Hitboxes should be on their own collision layer
	# Layer 3 = Hitboxes
	collision_layer = 4  # Binary 100 (layer 3)
	# Monitor for Hurtboxes on layer 4
	collision_mask = 8   # Binary 1000 (layer 4)
	
	# Connect to area entered signal
	area_entered.connect(_on_hurtbox_entered)

func _on_hurtbox_entered(hurtbox: Area2D) -> void:
	if hurtbox is Hurtbox:
		# Prevent self-damage: check if the hurtbox belongs to our owner
		if owner_entity and hurtbox.get_parent() == owner_entity:
			return
			
		hurtbox.take_damage(damage, knockback_force, global_position)
