extends Node3D
## Brings our blocky dinosaur to life — no fancy 3D animation software needed!
##
## We simply rotate the legs, tail, and head a little bit on every frame,
## using the sine wave (a smooth up-and-down wiggle from math class) to make
## the motion flow back and forth. Driving animation with code and math like
## this is called "procedural animation." It's a brilliant way to *see* how
## movement actually works instead of it being hidden inside a tool.

# --- The body parts we'll move ---
# The "$" is a shortcut for "find this child node." @onready means "grab it
# the moment the dinosaur appears in the game."
@onready var body: Node3D = $Body
@onready var head: Node3D = $Body/HeadPivot
@onready var tail: Node3D = $Body/TailPivot
@onready var hip_left: Node3D = $HipLeft
@onready var hip_right: Node3D = $HipRight

# Our parent node is the dinosaur itself. We peek at it to see how fast it's
# moving, so the legs step quickly when running and slowly when strolling.
@onready var dino: CharacterBody3D = get_parent()

## How quickly the legs take steps.
@export var step_speed: float = 1.6
## How far the legs swing forward and back (in radians — about 40 degrees).
@export var step_swing: float = 0.7
## How far the tail and head sway side to side.
@export var sway_amount: float = 0.35
## How much the body bounces up and down while walking.
@export var bob_height: float = 0.08

var _phase: float = 0.0        # where we are in the walking cycle
var _body_rest_y: float = 0.0  # the body's normal resting height


func _ready() -> void:
	# Remember where the body normally sits so we can bob around that spot.
	_body_rest_y = body.position.y


func _process(delta: float) -> void:
	# How fast are we moving across the ground? (We ignore up/down jumping.)
	var ground_speed: float = Vector2(dino.velocity.x, dino.velocity.z).length()
	var is_walking: bool = ground_speed > 0.5

	if is_walking:
		# Move further through the walk cycle the faster we travel.
		_phase += delta * step_speed * ground_speed
		# sin() gives a smooth value that slides between -1 and +1.
		var swing: float = sin(_phase)

		# Legs swing opposite each other — left forward while right goes back.
		hip_left.rotation.x = swing * step_swing
		hip_right.rotation.x = -swing * step_swing

		# The tail swishes, and the head leans the other way to balance.
		tail.rotation.y = swing * sway_amount
		head.rotation.y = -swing * sway_amount * 0.5

		# Body bounces up on each footfall. absf() turns the wave into two
		# little bounces per full cycle — one for each step.
		body.position.y = _body_rest_y + absf(swing) * bob_height
	else:
		# Standing still: gently ease every part back to a calm resting pose.
		hip_left.rotation.x = lerp_angle(hip_left.rotation.x, 0.0, 0.15)
		hip_right.rotation.x = lerp_angle(hip_right.rotation.x, 0.0, 0.15)
		tail.rotation.y = lerp_angle(tail.rotation.y, 0.0, 0.15)
		head.rotation.y = lerp_angle(head.rotation.y, 0.0, 0.15)

		# ...and breathe slowly, so even a resting dinosaur feels alive.
		_phase += delta * 2.0
		body.position.y = _body_rest_y + sin(_phase) * 0.02
