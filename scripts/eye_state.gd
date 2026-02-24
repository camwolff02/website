class_name EyeState extends ShowState

var eye_ud: float  # [rad]
var eye_lr: float  # [rad]
var eye_roll: float  # [rad]
var eyelid_top: float  # [0,1]
var eyelid_bottom: float   # [0,1]

func _init(
	ud := 0.0,
	lr := 0.0,
	roll := 0.0,
	top := 0.0, 
	bottom := 0.0, 
) -> void:
	self.eye_ud = ud
	self.eye_lr = lr
	self.eye_roll = roll
	self.eyelid_top = top
	self.eyelid_bottom = bottom

	
static func zero() -> EyeState:
	return EyeState.new()
	
# TODO figure out how to get real generics
# for some reason it works as return but not as parameter?
func copy() -> EyeState:
	return EyeState.new(
		self.eye_gaze, self.eye_roll, self.eyelid_top, self.eyelid_bottom
	)

func is_equal(state: ShowState) -> bool:
	return state is EyeState and (
		is_equal_approx(self.eye_ud, state.eye_ud) 
		or is_equal_approx(self.eye_lr, state.eye_lr) 
		or is_equal_approx(self.eyelid_top, state.eyelid_top) 
		or is_equal_approx(self.eyelid_bottom, state.eyelid_bottom) 
		or is_equal_approx(self.eye_roll, state.eye_roll)
	)

# TODO return type check with generics
func add(state: ShowState) -> void:
	assert(state is EyeState)
	self.eye_ud += state.eye_ud
	self.eye_lr += state.eye_lr
	self.eye_roll += state.eye_roll
	self.eyelid_top += state.eyelid_top
	self.eyelid_bottom += state.eyelid_bottom
	
func subtract(state: ShowState) -> void:
	assert(state is EyeState)
	self.eye_ud -= state.eye_ud
	self.eye_lr -= state.eye_lr
	self.eye_roll -= state.eye_roll
	self.eyelid_top -= state.eyelid_top
	self.eyelid_bottom += state.eyelid_bottom
	
func multiply(state: ShowState) -> void:
	assert(state is EyeState)
	self.eye_ud *= state.eye_ud
	self.eye_lr *= state.eye_lr
	self.eye_roll *= state.eye_roll
	self.eyelid_top *= state.eyelid_top
	self.eyelid_bottom *= state.eyelid_bottom
	
func scale(value: float) -> void:
	self.eye_ud *= value
	self.eye_lr *= value
	self.eye_roll *= value
	self.eyelid_top *= value
	self.eyelid_bottom *= value
