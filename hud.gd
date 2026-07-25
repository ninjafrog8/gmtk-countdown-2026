extends Control
class_name HUD

@onready var timer: Timer = $Timer

@onready var group: Control = $HBoxContainer
@onready var label: Control = $HBoxContainer/Label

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
	Util.squish(group)
	# group.pivot_offset = group.size / 2.0
	#
	# var tween = create_tween()
	# tween.tween_property(group, "scale", Vector2(1.2, 1.1), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	# tween.tween_property(group, "scale", Vector2(1.0, 1.0), 0.1)
