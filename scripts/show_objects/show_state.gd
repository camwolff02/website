@abstract
class_name ShowState extends Node

@abstract
func zero() -> ShowState

@abstract	
func copy() -> ShowState

@abstract
func is_equal(state: ShowState) -> bool

@abstract
func add(state: ShowState) -> void

@abstract	
func subtract(state: ShowState) -> void

@abstract	
func multiply(state: ShowState) -> void

@abstract	
func scale(value: float) -> void
