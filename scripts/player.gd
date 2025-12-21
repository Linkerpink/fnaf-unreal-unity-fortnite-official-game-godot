extends Node3D

@onready var cam = $Camera3D
var mouse_pos_center : Vector2


func _process(delta: float) -> void:
	mouse_pos_center = get_viewport().get_mouse_position()
