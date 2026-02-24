class_name BlinkShow extends ShowObject

@export var speed := 0.1  # [rad/s]

var initial_state: EyeState
var closed_state := EyeState.new()
var closing := false
var opening := false

func _new(state: EyeState) -> void:
	initial_state = state	
	closing = true

func get_next_state(state: EyeState) -> EyeState:
	var new_state = state.copy()
	if closing:
		new_state.eyelid_top -= speed
		new_state.eyelid_bottom -= speed
	
		if is_equal_approx(state.eyelid_top, 0.0) and is_equal_approx(state.eyelid_bottom, 0.0):
			closing = false	
			opening = true
			new_state.eyelid_top -= speed
			new_state.eyelid_bottom -= speed
	
	return new_state
