extends Node

func mystery(num: int) -> Option:
	if num % 2 == 0:
		print("mystery is something")
		return Some.new(num)
	print("mystery is nothing")
	return None.new()

func _ready() -> void:
	var o1: Option = mystery(4)
	var o2: Option = mystery(3)
	
	var y: int
	
	match o1:
		Some:
			y = o1._value
		None:
			pass
	print(y)

	match o1:
		Some:
			y = o1._value
		None:
			pass
	print(y)
