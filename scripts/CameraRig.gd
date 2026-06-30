extends Camera3D
## A friendly follow-camera.
##
## This camera floats above and behind the dinosaur and always looks at it.
## Because it gently glides to catch up (instead of snapping), the camera
## feels smooth and alive. Later we can teach it to swing around with the
## mouse, but for now it simply follows.

## The thing to follow. You can drag the Dinosaur node onto this slot in the
## editor, but if you leave it empty we'll find the player all by ourselves.
@export var target: Node3D
## Where the camera sits compared to the dinosaur: 5.5 up and 9 back.
@export var offset: Vector3 = Vector3(0.0, 5.5, 9.0)
## How fast the camera catches up. Smaller = smoother and more laid-back.
@export var follow_speed: float = 5.0
## How high up the dinosaur we aim, so we look at its body, not its toes.
@export var look_height: float = 1.5


# _ready runs once when the camera appears. If nobody told us what to follow,
# we grab the first creature we can find. Normally the CharacterSwitcher sets
# this for us and changes it whenever the player switches dinosaurs.
func _ready() -> void:
	if target == null:
		target = get_tree().get_first_node_in_group("creatures")


# _process runs once every drawn frame. Camera movement lives here so the
# picture looks smooth, matching however fast your screen refreshes.
func _process(delta: float) -> void:
	# If nobody told us what to follow, do nothing (avoids errors).
	if target == null:
		return

	# Where we would LIKE the camera to be: above and behind the dinosaur.
	var desired_position: Vector3 = target.global_position + offset

	# Glide toward that spot a little each frame instead of teleporting.
	# "lerp" means "move part-way there" — that is what makes it smooth.
	global_position = global_position.lerp(desired_position, follow_speed * delta)

	# Point the camera at the dinosaur's body (a little above its feet).
	look_at(target.global_position + Vector3(0.0, look_height, 0.0))
