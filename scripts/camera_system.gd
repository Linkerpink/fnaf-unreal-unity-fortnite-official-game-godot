extends Control
class_name CameraSystem

@onready var cams_map = $"Cameras Map"

var cams_open : bool = false

enum Cameras {
	ShowStage,
	DiningArea,
	PirateCove,
	WestHallA,
	WestHallB,
	SupplyCloset,
	EastHallA,
	EastHallB,
	BackStage,
	Kitchen,
	Restrooms
}


var current_camera : Cameras = Cameras.ShowStage


func _ready() -> void:
	cams_map.hide()


func set_camera(cam : Cameras):
	current_camera = cam
	
	for c : CameraButton in cams_map.get_children():
		var bg : TextureRect = c.get_child(0)
		if c.cam == current_camera:
			bg.self_modulate = Color.FOREST_GREEN
		else:
			bg.self_modulate = Color(0.208, 0.208, 0.208, 1.0)


func _on_camera_button_mouse_entered() -> void:
	cams_open = !cams_open
	
	if cams_open:
		cams_map.show()
	else:
		cams_map.hide()
