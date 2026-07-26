extends WorldEnvironment

# @onready var timer: Timer = $Timer
# var count = 0

var current_colour := Color.from_string("#CDD7D6", Color.AQUA)
var effecting = false

func second():
	# if count % 2 == 1:
	if effecting:
		return
	
	var tween = create_tween()

	# var target_blend := 0.4 if (count % 2 == 1) else 0.1
	var target_blend := 0.4
	var pulse_color := current_colour.lerp(Color.from_string("#777DA7", Color.RED), target_blend)

	tween.tween_property(environment, "background_color", pulse_color, 0.05)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_OUT)

	tween.tween_property(environment, "background_color", current_colour, 0.12)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)


func effect():
	# if count % 2 == 1:
	effecting = true
	var tween = create_tween()

	# var target_blend := 0.4 if (count % 2 == 1) else 0.1
	var target_blend := 0.8
	var pulse_color := current_colour.lerp(Color.from_string("#777DA7", Color.RED), target_blend)

	tween.tween_property(environment, "background_color", pulse_color, 0.05)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_OUT)

	tween.tween_property(environment, "background_color", current_colour, 0.30)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	# Game.full_tick.emit()
	await tween.finished
	effecting = false

	# count += 1


func _ready():
	Game.full_tick.connect(second)
	Game.do_effect.connect(effect)

	environment.background_color = current_colour

	# timer.start()
	# timer.timeout.connect(second)
