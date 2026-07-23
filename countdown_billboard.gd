extends MeshInstance3D

@onready var timer: Timer = $Timer
@onready var label: Label = $SubViewport/Control/Label

func _ready():
	Game.countdown_set.connect(func(time):
		timer.start(time)
	)

func _process(delta: float) -> void:

	label.text = str(timer.time_left).pad_decimals(2)
