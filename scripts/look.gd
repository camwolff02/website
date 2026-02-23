extends Node3D

@export var interface_depth: float = 1.0

# TODO impl look as Velocity PID control to avoid jumping when cursor is lost
func _process(delta: float) -> void:
	var cam := get_viewport().get_camera_3d()
	var mousepos := get_viewport().get_mouse_position()
	var pos := cam.project_position(mousepos, interface_depth)
	self.look_at(pos, Vector3.UP, true)
