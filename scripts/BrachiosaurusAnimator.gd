extends Node3D
## Animates the Brachiosaurus — our friendly giant.
##
## When standing still it breathes and its long neck sways as if browsing the
## treetops. When the player steers it, all four legs walk with a natural
## diagonal gait (front-left and back-right step together, then the other two),
## the body sways, and the neck bobs. All from sine waves, like our theropod.

@onready var body: Node3D = $Body
@onready var neck: Node3D = $Body/NeckPivot
@onready var tail: Node3D = $Body/TailPivot
@onready var leg_fl: Node3D = $LegFL
@onready var leg_fr: Node3D = $LegFR
@onready var leg_bl: Node3D = $LegBL
@onready var leg_br: Node3D = $LegBR

# Our parent is the Brachiosaurus body; we peek at its speed.
@onready var creature: CharacterBody3D = get_parent()

## How quickly the big legs take steps.
@export var step_speed: float = 1.1
## How far each leg swings (radians). Sauropods take slow, stately steps.
@export var step_swing: float = 0.3
## How far the long neck sways from side to side.
@export var neck_sway: float = 0.13
## How far the tail drifts.
@export var tail_sway: float = 0.09
## How much the body rises and falls breathing while resting.
@export var breathe: float = 0.05

var _phase: float = 0.0
var _t: float = 0.0
var _body_rest_y: float = 0.0


func _ready() -> void:
	_body_rest_y = body.position.y


func _process(delta: float) -> void:
	_t += delta
	var ground_speed: float = Vector2(creature.velocity.x, creature.velocity.z).length()
	var is_walking: bool = ground_speed > 0.4

	# The neck and tail always drift gently, walking or not.
	neck.rotation.y = sin(_t * 0.5) * neck_sway
	tail.rotation.y = sin(_t * 0.45 + 1.0) * tail_sway

	if is_walking:
		_phase += delta * step_speed * ground_speed
		var s: float = sin(_phase)
		# Diagonal gait: FL + BR swing together; FR + BL swing the opposite way.
		leg_fl.rotation.x = s * step_swing
		leg_br.rotation.x = s * step_swing
		leg_fr.rotation.x = -s * step_swing
		leg_bl.rotation.x = -s * step_swing
		# Heavy body rolls a little with each step.
		body.position.y = _body_rest_y + absf(s) * 0.06
		neck.rotation.x = sin(_t * 0.37) * 0.04
	else:
		# Ease the legs back to standing and breathe slowly.
		for leg in [leg_fl, leg_fr, leg_bl, leg_br]:
			leg.rotation.x = lerp_angle(leg.rotation.x, 0.0, 0.1)
		neck.rotation.x = lerp_angle(neck.rotation.x, sin(_t * 0.37) * 0.06, 0.1)
		body.position.y = _body_rest_y + sin(_t * 0.7) * breathe
