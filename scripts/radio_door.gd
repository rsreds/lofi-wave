extends StaticBody3D

var hovered:bool = false
var clicked:bool = false
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

func _input(event):
	if hovered and event.is_action_pressed("click"):
		visible = false
		collision_shape_3d.disabled = true
		process_mode = Node.PROCESS_MODE_DISABLED
		
func _on_mouse_entered() -> void:
	hovered = true

func _on_mouse_exited() -> void:
	hovered = false
