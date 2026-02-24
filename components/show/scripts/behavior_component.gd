extends Node

@export var controller: ShowController
@export var layers: Array[ShowObject]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	# Process each layer of the show
	for layer in layers:
		pass
