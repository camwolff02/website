class_name EyeController extends ShowController

#region eye axis controllers
@export var eye_ud: Servo
@export var eye_lr: Servo
@export var eye_roll: Servo
@export var eyelid_top: Servo
@export var eyelid_bottom: Servo
#endregion

func command(state: ShowState) -> void:
	assert(state is EyeState)
	var top = lerp(eyelid_top.servo_min, eyelid_top.servo_max, state.eyelid_top)
	var bottom = lerp(
		eyelid_bottom.servo_min, eyelid_bottom.servo_max, state.eyelid_bottom
	)
	eye_ud.write(state.eye_ud)
	eye_lr.write(state.eye_lr)
	eye_roll.write(state.eye_roll)
	eyelid_top.write(top)
	eyelid_bottom.write(bottom)
