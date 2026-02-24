class_name GroupShow extends ShowObject

var _dominant: ShowObject
var _subordinate: ShowObject

func _init(dominant: ShowObject, subordinate: ShowObject) -> void:
	self._dominant = dominant	
	self._subordinate = subordinate

func apply(state: ShowState) -> void:
	self._subordinate.apply(state)
	self._dominant.apply(state)
