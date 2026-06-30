extends CharacterBody3D
## The dinosaur you control!
##
## This script reads the keyboard and moves the dinosaur around the world.
## A "CharacterBody3D" is Godot's special node for things the player steers:
## it knows how to slide along the ground and bump into walls for us.
##
## Every block below is numbered and commented. The best way to learn is to
## change a number, press Play, and see what happens. Nothing here can break
## your computer — experiment freely!

## How fast the dinosaur walks, in meters per second. (Try 3, try 10!)
@export var walk_speed: float = 6.0
## How fast it runs when you hold the run key (Shift).
@export var run_speed: float = 11.0
## How quickly it spins to face the way it is moving. Bigger = snappier turns.
@export var turn_speed: float = 10.0
## How hard the dinosaur jumps. Bigger = higher jump.
@export var jump_strength: float = 8.0
## How strongly gravity pulls the dinosaur back down to the ground.
@export var gravity: float = 22.0


# _ready runs once, right when the dinosaur appears in the game.
func _ready() -> void:
	# Tell the rest of the game "I am the player!" The camera looks for
	# whoever is in the "player" group so it knows what to follow.
	add_to_group("player")


# _physics_process runs many times per second, at a steady pace. It is the
# right place for movement, because movement should feel the same on a fast
# computer and a slow one. "delta" is how many seconds passed since last time.
func _physics_process(delta: float) -> void:
	# --- 1. Which way does the player want to go? ---
	# get_vector reads the four movement keys and gives us a little arrow.
	# Left/right becomes the X part; forward/back becomes the Y part.
	var input_dir: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_forward", "move_back")
	# Lay that flat arrow onto the ground. In 3D, X is sideways and
	# Z is forward/back. (Y points up, but walking doesn't change height.)
	var direction: Vector3 = Vector3(input_dir.x, 0.0, input_dir.y)

	# --- 2. Walk or run? ---
	# If the run key is held down, use the faster speed.
	var speed: float = run_speed if Input.is_action_pressed("run") else walk_speed

	# --- 3. Set how fast we move sideways and forward/back ---
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	# --- 4. Gravity and jumping ---
	if is_on_floor():
		# Standing on the ground: stop falling.
		velocity.y = 0.0
		# Jump only when our feet are on the ground.
		if Input.is_action_just_pressed("jump"):
			velocity.y = jump_strength
	else:
		# In the air: gravity tugs us downward a bit more every frame.
		velocity.y -= gravity * delta

	# --- 5. Turn the dinosaur to face the way it is walking ---
	# Only turn if we are actually moving (length tells us "how much" input).
	if direction.length() > 0.1:
		# Work out the angle that points the way we're heading...
		var target_angle: float = atan2(-direction.x, -direction.z)
		# ...then rotate smoothly toward it instead of snapping instantly.
		rotation.y = lerp_angle(rotation.y, target_angle, turn_speed * delta)

	# --- 6. Actually move! ---
	# move_and_slide uses "velocity" to move the body and slide along the
	# ground and walls. This one line does a LOT of work for us.
	move_and_slide()
