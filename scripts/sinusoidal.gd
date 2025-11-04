extends Control

# --- Tunables (visible in the Inspector) ---
@export var amplitude: float = 40.0        # vertical amplitude in pixels
@export var frequency: float = 1.0         # number of cycles across the control width
@export var phase: float = 0.0             # phase offset (turns; 1.0 = 360°)
@export var speed: float = 0.25            # phase speed in turns per second when animating
@export var samples: int = 512             # how many points to sample (>=2)
@export var line_color: Color = Color(0.8, 0.9, 1.0, 1.0)
@export var line_width: float = 2.0
@export var baseline_offset: float = 0.5   # 0..1; 0 = top, 1 = bottom (where the center line sits)
@export var fill_under: bool = false       # fill area under the curve
@export var fill_color: Color = Color(0.1, 0.13, 0.2, 0.6)
@export var animate: bool = true           # animate the wave

var animate_phase: float = 0.0             # phase offset (turns; 1.0 = 360°)
const TAU := PI * 2.0

# --- lifecycle ---
func _ready() -> void:
	# ensure at least 2 samples
	samples = max(2, samples)
	# run _process only if we want animation (keeps editor cheaper)
	set_process(animate)
	queue_redraw()

func _process(delta: float) -> void:
	if animate:
		# phase is in turns (1.0 = 360 degrees). Convert turns -> radians inside _draw.
		animate_phase += speed * delta
		# keep phase stable numerically
		if abs(animate_phase) > 1000.0:
			animate_phase = fmod(animate_phase, 1.0)
		queue_redraw()
		
func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		queue_redraw() # redraw on resize

# --- drawing ---
func _draw() -> void:
	var w := size.x
	var h := size.y
	if w <= 0.0 or h <= 0.0:
		return

	# Create sampled points
	var pts := PackedVector2Array()
	pts.resize(samples)

	for i in range(samples):
		var t := float(i) / float(samples - 1)         # 0..1 across width
		var x := t * w
		# angle in radians: (frequency * t + phase) turns -> times TAU
		var angle := (frequency * t + phase + animate_phase) * TAU
		var y := h * baseline_offset + sin(angle) * amplitude
		pts[i] = Vector2(x, y)

	# Optional: fill area under the curve
	if fill_under:
		# build polygon: curve points + bottom-right + bottom-left
		var poly := pts.duplicate()
		poly.append(Vector2(w, h))    # bottom-right
		poly.append(Vector2(0, h))    # bottom-left
		draw_polygon(poly, [fill_color])

	# Draw the sinusoidal polyline (antialiased)
	draw_polyline(pts, line_color, line_width, true)
