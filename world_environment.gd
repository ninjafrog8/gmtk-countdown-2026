extends WorldEnvironment

@onready var timer: Timer = $Timer

func second():
	var tween = create_tween()
	var current_colour = environment.background_color
	tween.tween_property(environment, "background_color", current_colour.lerp(Color.ROSY_BROWN, 0.3), 0.1)
	tween.tween_property(environment, "background_color", current_colour, 0.2)


func _ready():
	timer.start()
	timer.timeout.connect(second)
