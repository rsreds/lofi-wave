extends Control
@onready var sinusoidal: Control = $Sinusoidal

func set_phase(phase:float):
	sinusoidal.phase = phase

func set_amplitude(amplitude:float):
	sinusoidal.amplitude = amplitude

func set_frequency(frequency:float):
	sinusoidal.frequency = frequency
