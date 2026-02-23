class_name Servo extends Node

@export var joint: Node3D
@export var axis: Vector3
@export var axis_min: float  # [rad]
@export var axis_max: float  # [rad]
@export var invert: bool = false # TODO figure out how to use

@export var servo_min := 0.0
@export var servo_max := 180.0

var a_min = deg_to_rad(axis_min)
var a_max = deg_to_rad(axis_max)
var s_min = deg_to_rad(servo_min)
var s_max = deg_to_rad(servo_max)

# NOTE: Value should be in degrees
func write(angle: float) -> void:
	# clamp, convert to rad, then map to world space
	angle = clamp(angle, servo_min, servo_max)
	angle = deg_to_rad(angle)
	angle = a_min + (angle - s_max) / (s_max - s_min) * (a_max - a_min)
	joint.transform.basis = Basis(axis, angle)	

# TODO impl	
func read() -> float:
	return 0.0
