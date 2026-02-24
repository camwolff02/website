class_name SequenceShow extends ShowObject

var _first: ShowObject
var _second: ShowObject

func _init(first: ShowObject, second: ShowObject) -> void:
	self._first = first	
	self._second = second

func apply(state: ShowState) -> void:
	# TODO ??? how the fuck do we deal with time????
	# Maybe we have a way for shows to "signal" when they are finished
	# we start by applying _first
	# then when _first is finished, we apply _second
	# finally when _second is finished, we signal this show is done
	pass
	
	# should shows run forever? or should they terminate?
