extends StaticBody3D

const MAX_FREQUENCY:float  = 5.
const MIN_FREQUENCY:float  = 0.
const STEPS:int = 90

var frequency:float = 0.
var frequency_step:float = (MAX_FREQUENCY - MIN_FREQUENCY)/float(STEPS)
var hovered:bool = false


signal frequency_changed(frequency:float)

func _input(event):
	if hovered and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			frequency = wrapf(frequency + frequency_step, MIN_FREQUENCY, MAX_FREQUENCY)
			rotation.y = (frequency - MIN_FREQUENCY) / MAX_FREQUENCY * 2 * PI
			frequency_changed.emit(frequency)
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			frequency = wrapf(frequency - frequency_step, MIN_FREQUENCY, MAX_FREQUENCY)
			rotation.y = (frequency - MIN_FREQUENCY) / MAX_FREQUENCY * 2 * PI
			frequency_changed.emit(frequency)

func _on_mouse_entered() -> void:
	hovered = true


func _on_mouse_exited() -> void:
	hovered = false
