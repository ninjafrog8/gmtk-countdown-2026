extends Node

signal change_level
signal on_collect_item(type)
signal do_effect(type)
signal on_slot_interact(slot_current)
signal on_slot_success(type)

@onready var timer: Timer = Timer.new()

var type = null
signal start_countdown(image, time: float, type: StringName)

signal countdown_timeout
signal player_exists(player)
signal full_tick

var current_level = 2
@onready var levels = ["res://main.tscn", "res://level1.tscn"]

var images = {
	&"speed": preload("res://assets/speed.png"),
	&"death": preload("res://assets/death.svg"),
	&"jump": preload("res://assets/jump.png"),
	&"shoot": preload("res://assets/icon.svg")
}

func countdown(type_, seconds):
	start_countdown.emit(images[type_], seconds, type_)

func _ready():
	# current_level = levels.find(get_tree().current_scene)

	add_child(timer)

	timer.one_shot = true
	timer.autostart = false

	timer.timeout.connect(func():
		countdown_timeout.emit()
		do_effect.emit(type)

		print("timeout")
	)
	start_countdown.connect(func(image, time, _type):
		type = _type
		print("timer set for", time)
		timer.start(time)
	)

	change_level.connect(func (): 
		current_level += 1

		var level
		if current_level < levels.size():
			level = levels[current_level]
		else:
			level = "res://endgame.tscn"
		get_tree().change_scene_to_file.call_deferred(level)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	)
