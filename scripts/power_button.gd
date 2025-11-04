extends StaticBody3D

@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@onready var omni_light_3d: OmniLight3D = $MeshInstance3D/OmniLight3D
var hovered:bool = false
var clicked:bool = false

func _ready() -> void:
	_update()

func _input(event):
	if hovered and event.is_action_pressed("click"):
		clicked = not clicked
		_update()

func _update() -> void:
	if clicked:
		mesh_instance_3d.position.y = -0.01
		mesh_instance_3d.mesh.material.emission_enabled = true
		omni_light_3d.visible = true
	else:
		mesh_instance_3d.position.y = 0
		mesh_instance_3d.mesh.material.emission_enabled = false
		omni_light_3d.visible = false
		

func _on_mouse_entered() -> void:
	hovered = true


func _on_mouse_exited() -> void:
	hovered = false
