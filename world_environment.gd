extends WorldEnvironment

@onready var timer: Timer = $Timer
var count = 0

func second():
	var tween = create_tween()
	var current_colour = environment.background_color
	if count % 2 == 1:
		tween.tween_property(environment, "background_color", current_colour.lerp(Color.from_string("#8C271E", Color.RED), 0.7), 0.15)
		tween.tween_property(environment, "background_color", current_colour, 0.1)
	else:
		tween.tween_property(environment, "background_color", current_colour.lerp(Color.from_string("#8C271E", Color.RED), 0.3), 0.15)
		tween.tween_property(environment, "background_color", current_colour, 0.1)

	count += 1


func _ready():
	timer.start()
	timer.timeout.connect(second)
