extends Node

@export var top_eyelid: Node3D
@export var bottom_eyelid: Node3D
@export var blink_duration: float = 0.1

@export var top_open: float = -60.0
@export var top_closed: float = 15.0
@export var bottom_open: float = -160.0
@export var bottom_closed: float = 105.0

const X := Vector3(1, 0, 0)

# TODO make bottom eyelid optional
# TODO make eyelids tilt with eye movement
# TODO factor out into subsumtpion
var top_open_basis := Basis(X, deg_to_rad(top_open))
var top_closed_basis := Basis(X, deg_to_rad(top_closed))
var bottom_open_basis := Basis(X, deg_to_rad(bottom_open))
var bottom_closed_basis := Basis(X, deg_to_rad(bottom_closed))

var half_blink_duration = blink_duration / 2
var start_blink: bool = false
var blinking: bool = false
var blink_time: float = 0.0

func _ready() -> void:
	top_eyelid.transform.basis = top_open_basis
	bottom_eyelid.transform.basis = bottom_open_basis
	
func _process(delta: float) -> void:
	var t_open = Quaternion(top_open_basis)
	var t_closed = Quaternion(top_closed_basis)
	var b_open = Quaternion(bottom_open_basis)
	var b_closed = Quaternion(bottom_closed_basis)
	
	print(delta)
	if start_blink:
		top_eyelid.transform.basis = top_open_basis
		bottom_eyelid.transform.basis = bottom_open_basis
		start_blink = false
		blinking = true
	elif blinking:
		var t_new: Quaternion	
		var b_new: Quaternion	
		blink_time += delta
		
		if blink_time <= half_blink_duration:
			t_new = t_open.slerp(t_closed, blink_time / half_blink_duration)
			b_new = b_open.slerp(b_closed, blink_time / half_blink_duration)
		elif blink_time <= blink_duration:
			t_new = t_closed.slerp(t_open, (blink_time - half_blink_duration) / half_blink_duration)
			b_new = b_closed.slerp(b_open, (blink_time - half_blink_duration) / half_blink_duration)
		else:	
			blinking = false
			blink_time = 0.0
			t_new = t_open
			b_new = b_open
			
		top_eyelid.transform.basis = Basis(t_new)
		bottom_eyelid.transform.basis = Basis(b_new)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("my_action"):
		start_blink = true
