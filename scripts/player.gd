extends CharacterBody2D

const JUMP_VELOCITY = -400.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var main_node = get_parent()

func _physics_process(delta: float) -> void:
	# Stop moving if the game hasn't started or is already over
	if not main_node.game_started or main_node.game_over:
		return

	# Add gravity
	velocity.y += gravity * delta

	# Flap upward on jump
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	# Trigger Game Over if the bat falls off the bottom or flies above the top!
	if global_position.y > 650 or global_position.y < -20:
		main_node.show_game_over()
