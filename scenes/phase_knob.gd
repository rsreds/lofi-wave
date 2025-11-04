extends StaticBody3D

const MAX_PHASE:float  = 1.
const MIN_PHASE:float  = 0.
const STEPS:int = 90

var phase:float = 0.
var phase_step:float = (MAX_PHASE - MIN_PHASE)/float(STEPS)
var hovered:bool = false


signal phase_changed(phase:float)

func _input(event):
	if hovered and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			phase = wrapf(phase + phase_step, MIN_PHASE, MAX_PHASE)
			rotation.y = (phase - MIN_PHASE) / MAX_PHASE * 2*PI
			phase_changed.emit(phase)
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			phase = wrapf(phase - phase_step, MIN_PHASE, MAX_PHASE)
			rotation.y = (phase - MIN_PHASE) / MAX_PHASE * 2*PI
			phase_changed.emit(phase)

func _on_mouse_entered() -> void:
	hovered = true


func _on_mouse_exited() -> void:
	hovered = false
