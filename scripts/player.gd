extends Node3D

@onready var cam = $Camera3D
var mouse_pos : Vector2

func _unhandled_input(event):
	if(event is InputEventMouseMotion):
		mouse_pos = event.relative
		print(mouse_pos)
