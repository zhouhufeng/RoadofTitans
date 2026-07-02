extends Node
## Lets the player switch which dinosaur they are controlling — just like
## choosing your creature in Path of Titans!
##
## It keeps a list of dinosaurs. Exactly one is "controlled" at a time; the
## camera follows that one. Press the switch key (Tab) to hop to the next.

## The dinosaurs you can play, in order. Drag them here in the editor.
@export var creatures: Array[NodePath] = []
## The follow-camera that should point at whoever we're controlling.
@export var camera_path: NodePath
## Optional on-screen label that shows which dinosaur you're playing.
@export var label_path: NodePath

var _list: Array[Node] = []
var _camera: Camera3D
var _label: Label
var _active: int = 0


func _ready() -> void:
	_camera = get_node_or_null(camera_path)
	_label = get_node_or_null(label_path)
	for p in creatures:
		var c := get_node_or_null(p)
		if c != null:
			_list.append(c)
	# Start by controlling the first dinosaur in the list.
	_set_active(0)


# We use _input (not _unhandled_input) so the Tab press reaches us before
# Godot's built-in menu navigation can swallow it.
func _input(event: InputEvent) -> void:
	# When the switch key is pressed, move on to the next dinosaur (and wrap
	# back to the first after the last one).
	if event.is_action_pressed("switch"):
		_set_active(_active + 1)
		get_viewport().set_input_as_handled()


func _set_active(index: int) -> void:
	if _list.is_empty():
		return
	_active = index % _list.size()
	# Tell each dinosaur whether it is the one being steered.
	for i in _list.size():
		_list[i].controlled = (i == _active)
	# Point the camera at the dinosaur we're now controlling, and frame it the
	# way this dinosaur likes (giants want the camera further back and higher).
	if _camera != null:
		var creature: Node = _list[_active]
		_camera.target = creature
		_camera.offset = creature.camera_offset
		_camera.look_height = creature.camera_look_height
	# Update the on-screen hint.
	if _label != null:
		_label.text = "Playing: %s\nWASD move · Shift run · Space jump · Tab: switch dinosaur" % _list[_active].name
