extends Button
class_name CameraButton

var cam_system : CameraSystem
@onready var label : RichTextLabel = $RichTextLabel

@export var cam : CameraSystem.Cameras
@export var cam_name : String = "CAM"


func _ready() -> void:
	cam_system = get_tree().get_first_node_in_group("camera_system")
	label.text = cam_name


func _on_pressed() -> void:
	if cam_system != null:
		print("fornmtitre")
		cam_system.set_camera(cam)
