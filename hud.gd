extends Control
class_name HUD

@onready var timer: Timer = $Timer

@onready var label: Label = $HBoxContainer/Label

@onready var texture: TextureRect = $HBoxContainer/TextureRect

func _ready():
	Game.start_countdown.connect(func(img, time, ___):
		texture.texture = img
		timer.start(time)
	)

func _process(delta):

	label.text = "in " + str(timer.time_left).pad_decimals(0)
