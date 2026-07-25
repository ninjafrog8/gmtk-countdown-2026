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
	Game.full_tick.connect(squish)

func _process(delta):

	label.text = "in " + str(timer.time_left).pad_decimals(0)

func squish():
	var pivot_offset = label.size / 2.0

	var tween = create_tween()
	tween.tween_property(label, "scale", Vector2(1.5, 1.5), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(label, "scale", Vector2(1.0, 1.0), 0.1)
