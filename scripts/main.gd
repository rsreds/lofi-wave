extends Node3D

@onready var camera = $Camera3D
@onready var control_hint_panel = $CanvasLayerUI/ControlHint
@onready var phase_knob: StaticBody3D = $Radio/PhaseKnob
@onready var radio_screen: Control = $RadioSubViewport/RadioScreen
@onready var control_hint_label: Label = $CanvasLayerUI/ControlHint/Label

func _process(_delta):
	var mouse_pos = get_viewport().get_mouse_position()
	var from = camera.project_ray_origin(mouse_pos)
	var to = from + camera.project_ray_normal(mouse_pos) * 1000

	# Create a PhysicsRayQueryParameters3D object
	var ray = PhysicsRayQueryParameters3D.new()
	ray.from = from
	ray.to = to
	ray.collide_with_areas = true
	ray.collide_with_bodies = true

	# Perform the raycast
	var space_state = get_world_3d().direct_space_state
	var result = space_state.intersect_ray(ray)
	if result and result.collider.is_in_group('RadioControls'):
		control_hint_panel.visible = true
		control_hint_panel.position = mouse_pos
		control_hint_label.text = 'Scroll'
		if result.collider.is_in_group('ClickableControls'):
			control_hint_label.text = 'Click'
	else:
		control_hint_panel.visible = false

func _on_phase_knob_phase_changed(phase: float) -> void:
	radio_screen.set_phase(phase)
	print(phase)

func _on_frequency_knob_frequency_changed(frequency: float) -> void:
	radio_screen.set_frequency(frequency)
	print(frequency)

func _on_amplitude_knob_amplitude_changed(amplitude: float) -> void:
	radio_screen.set_amplitude(amplitude)
	print(amplitude)
