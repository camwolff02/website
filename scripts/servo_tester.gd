extends Node

@export var servos: Array[Servo]
@export var speed := 5.0  # [deg/s]
@export var speed_step := 1.0  # [deg/s]

var servo_pos: Array[float] = []
var current_servo := 0
var forward := false
var backward := false

func _ready() -> void:
	for i in range(len(servos)):
		servo_pos.append(0.0)
		
	print("Controlling: %s" % servos[current_servo].name)

func _process(delta: float) -> void:
	var servo = servos[current_servo]
	var pos = servo_pos[current_servo]
	
	if forward:
		pos += speed * delta
	elif backward: 
		pos -= speed * delta
		
	pos = clamp(pos, servo.servo_min, servo.servo_max)
	servo.write(pos)
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next"):
		current_servo += 1
		if current_servo >= len(servos):
			current_servo = 0
		print("Controlling: %s" % servos[current_servo].name)
	elif event.is_action_pressed("up") and not backward:
		forward = true
	elif event.is_action_released("up"):
		forward = false	
	elif event.is_action_pressed("down") and not forward:
		backward = true
	elif event.is_action_released("down"):
		backward = false
	elif event.is_action_pressed("left"):
		speed += speed_step
	elif event.is_action_pressed("right"):
		speed -= speed_step
	
