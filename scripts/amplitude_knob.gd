extends StaticBody3D

const MAX_AMPLITUDE:float  = 200.
const MIN_AMPLITUDE:float  = -200.
const STEPS:int = 90

var amplitude:float = 0.
var amplitude_step:float = (MAX_AMPLITUDE - MIN_AMPLITUDE)/float(STEPS)
var hovered:bool = false


signal amplitude_changed(amplitude:float)

func _input(event):
	if hovered and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			amplitude = wrapf(amplitude + amplitude_step, MIN_AMPLITUDE, MAX_AMPLITUDE)
			rotation.y = (amplitude - MIN_AMPLITUDE) / MAX_AMPLITUDE * PI
			amplitude_changed.emit(amplitude)
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			amplitude = wrapf(amplitude - amplitude_step, MIN_AMPLITUDE, MAX_AMPLITUDE)
			rotation.y = (amplitude - MIN_AMPLITUDE) / MAX_AMPLITUDE * PI
			amplitude_changed.emit(amplitude)

func _on_mouse_entered() -> void:
	hovered = true


func _on_mouse_exited() -> void:
	hovered = false
