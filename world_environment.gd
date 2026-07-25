extends WorldEnvironment

@onready var timer: Timer = $Timer
var count = 0

var current_colour := Color.from_string("#CDD7D6", Color.AQUA)

func second():
	var tween = create_tween()

# 1. Use EASE_OUT for the flash in (instant impact) and EASE_IN for fading back
# 2. Pick pulse intensity based on odd/even beat
	var target_blend := 0.75 if (count % 2 == 1) else 0.35
	var pulse_color := current_colour.lerp(Color.from_string("#8C271E", Color.RED), target_blend)

# Fast flash ON (0.05s) with a punchy curve
	tween.tween_property(environment, "background_color", pulse_color, 0.05)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_OUT)

# Smooth fade OUT back to normal (0.12s)
	tween.tween_property(environment, "background_color", current_colour, 0.12)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)

	if count % 2 == 1:
		Game.full_tick.emit()

	count += 1


func _ready():
	timer.start()
	timer.timeout.connect(second)
