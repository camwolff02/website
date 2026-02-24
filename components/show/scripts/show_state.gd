class_name ShowState extends Node

var data: Dictionary[StringName, float]
#
func _init(state: Dictionary[StringName, float]) -> void:
	self.data = state
	
#@abstract	
#func copy() -> ShowState
#
#@abstract
#func is_equal(state: ShowState) -> bool
#
#@abstract
#func add(state: ShowState) -> void
#
#@abstract	
#func subtract(state: ShowState) -> void
#
#@abstract	
#func multiply(state: ShowState) -> void
#
#@abstract	
#func scale(value: float) -> void
