extends Node

@export var eye: Node3D
@export var top_eyelid: Node3D
@export var bottom_eyelid: Node3D

@export var top_max: float = -60.0
@export var top_closed: float = 15.0
@export var bottom_open: float = -160.0
@export var bottom_closed: float = 105.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
